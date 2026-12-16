# Python for GRC  

Level 1 examples based on some examples from **GRC Engieering for AWS** by AJ Yawn  

**Level 1: compliant_s3.py**  
This takes a json (buckets.json) file as input and checks for evide the existence of encryption on the bucket e.g. AES256.  
It returns a .csv file/table listing the Bucket Name and Encryption as true of false.  This is evidence capture.  

Additionally, it prints non-compliant s3 buckets to the screen so the engineer, analyst or auditor can see what needs to be fixed or ticketed, depending on the role.  

Usage:  
`python3 compliant_s3.py`  

### Level 2 
Take the first example and create our own buckets.json file from a live AWS environment.  

Assumptions: you have ran `aws configure` for the account you are going to query.  

Create getbuckets.sh  
`$chmod +x getbuckes.sh`  

`$python3 compliant_s3`  



