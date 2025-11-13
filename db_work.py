import MySQLdb as mdb
conn = mdb.connect('localhost','root','','demo_26_05')
def get_partners():
    cur = conn.cursor()
    cur.execute(f"select partner.id, patner_type.name,partner.name,director,phone,rating,COALESCE(sum(orders.number),0) from partner inner join patner_type on partner.type_id = patner_type.id left join orders on orders.partner_id = partner.id group by partner.id;")
    res = cur.fetchall()
    cur.close()
    return res

def get_partner_types():
    cur = conn.cursor()
    cur.execute(f"select name from  patner_type")
    res = cur.fetchall()
    cur.close()
    return res

def get_type_id(name):
    cur = conn.cursor()
    cur.execute(f"select id from  patner_type where name = '{name}'")
    res = cur.fetchall()
    cur.close()
    return res

def add_partner(name,type,rating,address,director,phone,email):
    cur = conn.cursor()
    cur.execute(f"INSERT INTO `partner`( `type_id`, `name`, `director`, `email`, `phone`, `address`, `rating`) VALUES({type},'{name}','{director}','{email}','{phone}','{address}',{rating})")
    conn.commit()
    cur.close()
def get_partner_data(id):
    cur = conn.cursor()
    cur.execute(
        f"select  patner_type.name,partner.name,director,phone,rating,email,address from partner inner join patner_type on partner.type_id = patner_type.id where partner.id ={id};")
    res = cur.fetchall()
    cur.close()
    return res

def update_partner(id,name,type,rating,address,director,phone,email):
    cur = conn.cursor()
    cur.execute(f"UPDATE `partner` SET `type_id`={type},`name`='{name}',`director`='{director}',`email`='{email}',`phone`='{phone}',`address`='{address}',`rating`={rating} WHERE id = {id}")
    conn.commit()
    cur.close()

def get_orders(id):
    cur = conn.cursor()
    cur.execute(f" select product.name,number,sale_date from product inner join orders on orders.product_id = product.id where partner_id = {id};")
    res = cur.fetchall()
    cur.close()
    return res

def delete(id):
    cur = conn.cursor()
    cur.execute(f"delete from partner where id = {id}")
    conn.commit()
    cur.close()