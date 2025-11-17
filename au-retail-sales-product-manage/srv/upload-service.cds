using esp.productsubmission as esp from '../db/schema';

service UploadService {
   entity Submissions as projection on esp.Submissions;
   entity Suppliers    as projection on esp.Suppliers;
   entity Contacts     as projection on esp.Contacts;
   entity Product      as projection on esp.Products;
   @path: '/uploadBulk'
   @upload
   action uploadBulk(
       file : LargeBinary
   ) returns {
       success    : Integer;
       failed     : Integer;
   };
}