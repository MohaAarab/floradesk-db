--La liste des plantes avec le nom de leur catégorie, triée par nom.
SELECT
    plants.id,
    plants.name AS plante,
    plants.price,
    plants.stock,
    categories.name AS categorie
FROM plants
LEFT JOIN categories ON plants.category_id = categories.id
ORDER BY plants.name ASC;

--Les plantes en stock critique (stock inférieur ou égal au seuil).
SELECT
    id,
    name AS plante,
    stock,
    alerte AS seuil_critique
FROM plants
WHERE stock <= alerte;


--Le nombre de plantes par catégorie, catégories vides comprises.
SELECT
    categories.id,
    categories.name AS categorie,
    COUNT(plants.id) AS nombre_de_plantes
FROM categories
LEFT JOIN plants ON categories.id = plants.category_id
GROUP BY categories.id, categories.name;

--La valeur du stock (prix × stock) par catégorie.
select c.name,sum(p.price*p.stock) as value
from categories c
left join plants p
on c.id = p.category_id
group by c.name;

--Les plantes jamais commandées.
SELECT p.*
FROM plants p
LEFT JOIN order_items oi ON p.id = oi.plant_id
WHERE oi.plant_id IS NULL;

--Les clients qui n'ont jamais commandé.
SELECT c.*
FROM clients c
LEFT JOIN orders o ON c.id = o.client_id
WHERE o.client_id IS NULL;

--Le détail d'une commande : plantes, quantités, sous-totaux.
select
    order_id,
    group_concat(plant_id separator ',') as plants,
    sum(quantity) as quantity,
    sum(unit_price )as value
from order_items
group by order_id;

--Le total de chaque commande.

select
    order_id,
    group_concat(plant_id separator ',') as plants,
    sum(quantity) as quantity,
    sum(unit_price * quantity )as value
from order_items
group by order_id;


-- Le chiffre d'affaires par ville (commandes livrées seulement).
select
    c.city,
    sum(oi.quantity * oi.unit_price) as 'CA'
from clients c
inner join orders orr on c.id = orr.client_id
inner join order_items oi on oi.order_id = orr.id
where orr.status = 'delivered'
group by c.city;

-- Les 3 plantes les plus vendues, en quantité.
SELECT p.id, p.name, SUM(oi.quantity) AS total_vendu
FROM plants p
JOIN order_items oi ON p.id = oi.plant_id
GROUP BY p.id, p.name
ORDER BY total_vendu DESC
LIMIT 3;

-- Le fournisseur le moins cher pour chaque plante
SELECT p.name AS plante, s.name AS fournisseur, ps.purchase_price AS prix_achat
FROM plant_suppliers ps
JOIN plants p ON ps.plant_id = p.id
JOIN suppliers s ON ps.supplier_id = s.id
WHERE ps.purchase_price = (
    SELECT MIN(ps2.purchase_price)
    FROM plant_suppliers ps2
    WHERE ps2.plant_id = ps.plant_id
);

-- La marge de chaque plante
SELECT
    p.id,
    p.name,
    p.price AS prix_vente,
    MIN(ps.purchase_price) AS plus_petit_prix_achat,
    (p.price - MIN(ps.purchase_price)) AS marge
FROM plants p
LEFT JOIN plant_suppliers ps ON p.id = ps.plant_id
GROUP BY p.id, p.name, p.price;

-- Le client qui a dépensé le plus
SELECT c.id, c.name, SUM(oi.quantity * oi.unit_price) AS total_depense
FROM clients c
JOIN orders o ON c.id = o.client_id
JOIN order_items oi ON o.id = oi.order_id
GROUP BY c.id, c.name
ORDER BY total_depense DESC
LIMIT 1;

-- La vue
CREATE VIEW vstockcritique AS
SELECT id, name, stock, alerte
FROM plants
WHERE stock <= alerte;


-- Un INSERT, un UPDATE et un DELETE
INSERT INTO plants (name, price, category_id, stock, alerte)
VALUES ('Monstera Deliciosa', 29.99, 1, 15, 5);


UPDATE plants
SET stock = stock + 10
WHERE id = 1;


DELETE FROM plants
WHERE id = 1;
