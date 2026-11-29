import pandas as pd


def test_pandas_builds_a_dataframe() -> None:
    df = pd.DataFrame({"nome": ["ana", "bia"]})
    # print(df.shape)   # (2, 1): 2 linhas, 1 coluna
    assert df.shape == (2, 1)
