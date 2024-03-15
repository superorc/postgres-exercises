* move PGDATA to separate disk
* move pg_wal to separate disk
* disable root user ssh login, add sudo user with ssh key
* disable write-back disk drive cache - to prevent data lose in case of power issues # https://www.postgresql.org/docs/current/wal-reliability.html
* test for reliable I/O subsystem behavior using diskchecker.pl