import csv
from pathlib import Path


BASE_DIR = Path(__file__).resolve().parent.parent

INPUT_DIR = BASE_DIR / "input"
OUTPUT_DIR = BASE_DIR / "output"


def xer_to_csv(xer_file, output_dir):

    output_dir = Path(output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)

    tables = {}
    table = None

    # Extract XER data
    with open(xer_file, "r", encoding="cp1252") as file:

        for line in file:

            parts = line.rstrip("\r\n").split("\t")

            if parts[0] == "%T":

                table = parts[1]

                tables[table] = {
                    "columns": [],
                    "rows": []
                }

            elif parts[0] == "%F":

                tables[table]["columns"] = parts[1:]

            elif parts[0] == "%R":

                tables[table]["rows"].append(parts[1:])

    # Generate CSV files
    for table, data in tables.items():

        csv_file = output_dir / f"{table}.csv"

        with open(csv_file, "w", newline="", encoding="utf-8") as file:

            writer = csv.writer(file)

            writer.writerow(data["columns"])
            writer.writerows(data["rows"])

        print(f"{table}: {len(data['rows'])} records exported")


if __name__ == "__main__":

    xer_to_csv(
        INPUT_DIR / "EC00610.xer",
        OUTPUT_DIR
    )