const db_name=process.env.DB_NAME;
const db_user=process.env.DB_USER;
const db_pwd=process.env.DB_PWD;

db=db.getSiblingDB(db_name);

db.createUser(
    {
        user: db_user,
        pwd: db_pwd,
        roles: [
            {
                role: 'readWrite',
                db: db_name
            }
        ]
    }
)