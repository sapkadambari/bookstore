using { cuid , managed  } from '@sap/cds/common';
namespace tutorial.db;
entity Books : cuid, managed {
    title: String;
    Author : Association to Authors;
    Chapters : Composition of many Chapters on Chapters.books = $self;
}

entity Authors : cuid,managed{
    name: String;
    Books: Association to many Books on Books.Author = $self;
}

entity Chapters : cuid, managed {
    number : Integer;
    key books : Association to Books ; 
}