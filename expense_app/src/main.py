"""The point of entry to the Expense Tracker."""
import argparse
import yaml
from presentation_layer.expense_menu import run_menu


def main():
    """Read the config file and start the Expense Tracker."""
    parser = argparse.ArgumentParser()
    parser.add_argument('-c', '--configfile', required=True,
                        help='path to the YAML config file')
    args = parser.parse_args()
    with open(args.configfile, 'r') as f:
        config = yaml.safe_load(f)
    run_menu(config)


if __name__ == '__main__':
    main()