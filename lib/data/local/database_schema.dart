const createUsersTable = '''
CREATE TABLE users(
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  phone TEXT NOT NULL UNIQUE,
  role TEXT NOT NULL CHECK (role IN ('customer', 'admin'))
)''';

const createParcelsTable = '''
CREATE TABLE parcels(
  track_code TEXT PRIMARY KEY,
  owner_id TEXT NOT NULL REFERENCES users(id),
  description TEXT NOT NULL,
  status TEXT NOT NULL,
  weight_grams INTEGER CHECK (weight_grams > 0 AND weight_grams <= 1000000),
  price INTEGER,
  created_at TEXT NOT NULL
)''';

const createStatusHistoryTable = '''
CREATE TABLE status_history(
  track_code TEXT NOT NULL REFERENCES parcels(track_code) ON DELETE CASCADE,
  status TEXT NOT NULL,
  changed_at TEXT NOT NULL,
  PRIMARY KEY (track_code, status)
)''';

const createParcelOwnerIndex =
    'CREATE INDEX parcels_owner_index ON parcels(owner_id)';
