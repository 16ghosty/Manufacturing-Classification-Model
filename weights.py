from catboost import CatBoostClassifier

model = CatBoostClassifier()
model.load_model('catboost_model.cbm')

leaf_values = model.get_leaf_values()
print(leaf_values)