using { tutorial.db as db } from '../db/Schema';

Service Booksstoreservice{
entity Books as projection on db.Books ;
entity Authors as projection on db.Authors; 
entity Chapters as projection on db.Chapters; 
    
}
