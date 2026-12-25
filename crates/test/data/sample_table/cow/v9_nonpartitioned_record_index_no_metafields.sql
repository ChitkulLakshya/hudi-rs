/*
 * Licensed to the Apache Software Foundation (ASF) under one
 * or more contributor license agreements.  See the NOTICE file
 * distributed with this work for additional information
 * regarding copyright ownership.  The ASF licenses this file
 * to you under the Apache License, Version 2.0 (the
 * "License"); you may not use this file except in compliance
 * with the License.  You may obtain a copy of the License at
 *
 *   http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing,
 * software distributed under the License is distributed on an
 * "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
 * KIND, either express or implied.  See the License for the
 * specific language governing permissions and limitations
 * under the License.
 */

-- Written by Hudi 1.2.1 on Spark 3.5. The files leave `_hoodie_record_key` empty, so
-- the record index that Spark builds from that column holds no keys.

CREATE TABLE v9_nonpartitioned_record_index_no_metafields (
    id STRING,
    v STRING
)
USING HUDI
TBLPROPERTIES (
    type = 'cow',
    primaryKey = 'id',
    'hoodie.metadata.global.record.level.index.enable' = 'true',
    -- One file group per insert
    'hoodie.parquet.small.file.limit' = '0',
    'hoodie.populate.meta.fields' = 'false'
);

INSERT INTO v9_nonpartitioned_record_index_no_metafields VALUES ('k1', 'a');

INSERT INTO v9_nonpartitioned_record_index_no_metafields VALUES ('k2', 'b');
