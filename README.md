# Find a bike that fits

**Bicycle hire** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#2902) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#find-a-bike-that-fits)

**Is the right seat height available?** A hire desk should check the bike is back before promising it to a rider. A great fit is only half the answer.

Draw a band from seventy two to seventy six on a ruler. A parked bike needs to land inside the band.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-find-a-bike-that-fits.git
cd example-find-a-bike-that-fits
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | height | parked |
| --- | --- | --- |
| Blue | 70 | 1 |
| Red | 74 | 0 |
| Gold | 78 | 1 |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.cycles` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, height, parked
FROM unishop.cycles
ORDER BY id;
```

Look for the only seat in range. Red measures seventy four, but its parked flag is zero.

### 2. Answer the question

```sql
SELECT id
FROM unishop.cycles
WHERE height >= 72
AND height <= 76
AND parked = 1;
```

The result is empty. Blue is too short and Gold is too tall. The only matching bike is out.

```json
[]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

Change Red to parked in the sample and try again. An empty list can be a perfectly good answer.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
