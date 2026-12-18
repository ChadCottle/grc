import csv
import json
from pathlib import Path


def load_buckets(path: str | Path) -> list[dict]:
    """Load a list of S3 bucket encryption records from JSON."""
    with Path(path).open(encoding="utf-8") as f:
        data = json.load(f)
    if not isinstance(data, list):
        raise ValueError(f"Expected a JSON list in {path}, got {type(data).__name__}")
    return data


def get_encryption_details(bucket: dict) -> tuple[bool, str, bool | None]:
    """
    Inspect EncryptionRules and return:
    (is_encrypted, algorithm, bucket_key_enabled)
    """
    rules = bucket.get("EncryptionRules") or []
    for rule in rules:
        if not isinstance(rule, dict):
            continue
        default_sse = rule.get("ApplyServerSideEncryptionByDefault") or {}
        algorithm = default_sse.get("SSEAlgorithm")
        if algorithm:
            return True, algorithm, rule.get("BucketKeyEnabled")
    return False, "NONE", None


def main(
    input_path: str | Path = "./buckets.json",
    output_path: str | Path = "encryption_report.csv",
) -> None:
    buckets = load_buckets(input_path)

    with Path(output_path).open("w", newline="", encoding="utf-8") as f:
        writer = csv.writer(f)
        writer.writerow(["Bucket Name", "Encrypted", "Algorithm", "BucketKeyEnabled"])

        for bucket in buckets:
            name = bucket.get("BucketName", "<unknown>")
            encrypted, algorithm, bucket_key = get_encryption_details(bucket)
            writer.writerow([name, encrypted, algorithm, bucket_key])

            if not encrypted:
                print(f"\nWarning: {name} is not encrypted\n")


if __name__ == "__main__":
    main()
