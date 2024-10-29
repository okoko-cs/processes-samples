#!/usr/bin/env cwl-runner
cwlVersion: v1.0
$graph:
- class: Workflow
  id: gpos_test_workflow
  s:softwareVersion: 0.1.0
  label: GPOS test workflow
  doc: |
    This is a test workflow to validate the concepts of the
    GPOS CWL workflow:
    - The catalog event is passed as a string input parameter.
      The value is included directly in the input parameter's
      default value.
    - One of the first steps downloads the input data.
      The data is downloaded into the workflow's working directory.
      The input data referenced by the job order must match the
      data in the working directory.
    - The processors are run with the JobOrder from the catalog event.
      The job order is extracted from the catalog event by the first
      step of the workflow.
      The job order references the processor's input files using absolute
      paths. This path must match the workflow's working directory.
  s:keywords: GPOS, PoC

  requirements:
    ScatterFeatureRequirement: {}
    DockerRequirement:
      dockerOutputDirectory: /gpos/workdir

  inputs:
    preparation_event:
      label: "Preparation event"
      type: string?
      default: |
        {
          "uid": "14edbbc4-a8df-418a-83a9-d8e24fa7b272",
          "creationDate": "2024-10-17T12:01:00.978Z",
          "rsChainVersion": "0.0.1",
          "missionId": "CRYOSAT",
          "satelliteId": "",
          "keyObjectStorage": "CS_OPER_SIR1LRM_0__20240116T001507_20240116T002607_0001",
          "storagePath": "NOT_DEFINED",
          "productFamily": "GPOS",
          "podName": "cs2-l1lrm-preparation-worker",
          "allowedActions": [
                    "RESTART",
                    "RESUBMIT"
          ],
          "retryCounter": 0,
          "additionalFields": {
                    "t0PdgsDate": "2024-09-24T09:50:27.000000Z"
          },
          "metadata": {},
          "demandType": "NOMINAL",
          "debug": false,
          "timeliness": "",
          "executedWorkflowId": 37,
          "productProcessMode": "NOMINAL",
          "workDirectory": "/app/workdir/154/",
          "jobOrder": "/app/workdir/154/JobOrder.154.xml",
          "etadMode": "",
          "inputs": [
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OFFL_STR_ATTREF_20240115T215523_20240117T002322_E001",
                              "contentRef": "CS_OFFL_STR_ATTREF_20240115T215523_20240117T002322_E001"
                    },
                    {
                              "family": "GPOS",
                              "localPath": "/app/workdir/154/CS_OPER_SIR1LRM_0__20240116T001507_20240116T002607_0001",
                              "contentRef": "CS_OPER_SIR1LRM_0__20240116T001507_20240116T002607_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_MPL_ORBREF_20231016T000138_20241226T021206_0001",
                              "contentRef": "CS_OPER_MPL_ORBREF_20231016T000138_20241226T021206_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_MPL_ORBPRE_20240112T001000_20240211T001000_0001.EEF",
                              "contentRef": "CS_OPER_MPL_ORBPRE_20240112T001000_20240211T001000_0001.EEF"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_ORBDOR_20240115T215523_20240117T002323_F001",
                              "contentRef": "CS_OPER_AUX_ORBDOR_20240115T215523_20240117T002323_F001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_DORUSO_20100411T040029_20240216T044229_0001",
                              "contentRef": "CS_OPER_AUX_DORUSO_20100411T040029_20240216T044229_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_IPFDBA_20100701T000000_99999999T999999_0003.EEF",
                              "contentRef": "CS_OPER_AUX_IPFDBA_20100701T000000_99999999T999999_0003.EEF"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_IPFDBB_20100701T000000_99999999T999999_0003.EEF",
                              "contentRef": "CS_OPER_AUX_IPFDBB_20100701T000000_99999999T999999_0003.EEF"
                    },
                    {
                              "family": "GPOS",
                              "localPath": "/app/workdir/154/CS_OFFL_SIR_SICC1B_20240115T192149_20240115T192302_E001",
                              "contentRef": "CS_OFFL_SIR_SICC1B_20240115T192149_20240115T192302_E001"
                    },
                    {
                              "family": "GPOS",
                              "localPath": "/app/workdir/154/CS_OFFL_SIR1LRC11B_20240115T175108_20240115T175111_E001",
                              "contentRef": "CS_OFFL_SIR1LRC11B_20240115T175108_20240115T175111_E001"
                    },
                    {
                              "family": "GPOS",
                              "localPath": "/app/workdir/154/CS_OFFL_SIR1SAC21B_20240121T123318_20240121T123540_E001",
                              "contentRef": "CS_OFFL_SIR1SAC21B_20240121T123318_20240121T123540_E001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_OCTIDE_00000000T000000_99999999T999999_0003",
                              "contentRef": "CS_OPER_AUX_OCTIDE_00000000T000000_99999999T999999_0003"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_TDLOAD_00000000T000000_99999999T999999_0003",
                              "contentRef": "CS_OPER_AUX_TDLOAD_00000000T000000_99999999T999999_0003"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_POLLOC_19870101T000000_20250110T000000_0005",
                              "contentRef": "CS_OPER_AUX_POLLOC_19870101T000000_20250110T000000_0005"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_SURFPS_20240116T060000_20240116T060000_0001",
                              "contentRef": "CS_OPER_AUX_SURFPS_20240116T060000_20240116T060000_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_SURFPS_20240116T000000_20240116T000000_0001",
                              "contentRef": "CS_OPER_AUX_SURFPS_20240116T000000_20240116T000000_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_SEAMPS_20240116T000000_20240116T000000_0001",
                              "contentRef": "CS_OPER_AUX_SEAMPS_20240116T000000_20240116T000000_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_SEAMPS_20240116T060000_20240116T060000_0001",
                              "contentRef": "CS_OPER_AUX_SEAMPS_20240116T060000_20240116T060000_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_WETTRP_20240116T060000_20240116T060000_0001",
                              "contentRef": "CS_OPER_AUX_WETTRP_20240116T060000_20240116T060000_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_WETTRP_20240116T000000_20240116T000000_0001",
                              "contentRef": "CS_OPER_AUX_WETTRP_20240116T000000_20240116T000000_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_MOG_2D_20240116T060000_20240116T060000_0001",
                              "contentRef": "CS_OPER_AUX_MOG_2D_20240116T060000_20240116T060000_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_MOG_2D_20240116T000000_20240116T000000_0001",
                              "contentRef": "CS_OPER_AUX_MOG_2D_20240116T000000_20240116T000000_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_U_WIND_20240116T060000_20240116T060000_0001",
                              "contentRef": "CS_OPER_AUX_U_WIND_20240116T060000_20240116T060000_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_U_WIND_20240116T000000_20240116T000000_0001",
                              "contentRef": "CS_OPER_AUX_U_WIND_20240116T000000_20240116T000000_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_V_WIND_20240116T000000_20240116T000000_0001",
                              "contentRef": "CS_OPER_AUX_V_WIND_20240116T000000_20240116T000000_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_V_WIND_20240116T060000_20240116T060000_0001",
                              "contentRef": "CS_OPER_AUX_V_WIND_20240116T060000_20240116T060000_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_ALTGRD_20110504T100000_20301231T235959_0003",
                              "contentRef": "CS_OPER_AUX_ALTGRD_20110504T100000_20301231T235959_0003"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_IONGIM_20240116T000000_20240116T235959_0001",
                              "contentRef": "CS_OPER_AUX_IONGIM_20240116T000000_20240116T235959_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_SUNACT_19910101T000000_20250101T000000_0001",
                              "contentRef": "CS_OPER_AUX_SUNACT_19910101T000000_20250101T000000_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_DIPMAP_00000000T000000_99999999T999999_0002",
                              "contentRef": "CS_OPER_AUX_DIPMAP_00000000T000000_99999999T999999_0002"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_MICOEF_00000000T000000_99999999T999999_0002",
                              "contentRef": "CS_OPER_AUX_MICOEF_00000000T000000_99999999T999999_0002"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_LS_MAP_00000000T000000_99999999T999999_0002",
                              "contentRef": "CS_OPER_AUX_LS_MAP_00000000T000000_99999999T999999_0002"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_CARTWR_00000000T000000_99999999T999999_0002",
                              "contentRef": "CS_OPER_AUX_CARTWR_00000000T000000_99999999T999999_0002"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_PRSS00_00000000T000000_99999999T999999_0001",
                              "contentRef": "CS_OPER_AUX_PRSS00_00000000T000000_99999999T999999_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_PRSS06_00000000T000000_99999999T999999_0001",
                              "contentRef": "CS_OPER_AUX_PRSS06_00000000T000000_99999999T999999_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_PRSS12_00000000T000000_99999999T999999_0001",
                              "contentRef": "CS_OPER_AUX_PRSS12_00000000T000000_99999999T999999_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_PRSS18_00000000T000000_99999999T999999_0001",
                              "contentRef": "CS_OPER_AUX_PRSS18_00000000T000000_99999999T999999_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_S1AMPL_00000000T000000_99999999T999999_0001",
                              "contentRef": "CS_OPER_AUX_S1AMPL_00000000T000000_99999999T999999_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_S2AMPL_00000000T000000_99999999T999999_0001",
                              "contentRef": "CS_OPER_AUX_S2AMPL_00000000T000000_99999999T999999_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_S1PHAS_00000000T000000_99999999T999999_0001",
                              "contentRef": "CS_OPER_AUX_S1PHAS_00000000T000000_99999999T999999_0001"
                    },
                    {
                              "family": "AUXILIARY_FILE",
                              "localPath": "/app/workdir/154/CS_OPER_AUX_S2PHAS_00000000T000000_99999999T999999_0001",
                              "contentRef": "CS_OPER_AUX_S2PHAS_00000000T000000_99999999T999999_0001"
                    },
                    {
                              "family": "JOB_ORDER",
                              "localPath": "/app/workdir/154/JobOrder.154.xml",
                              "contentRef": "<Ipf_Job_Order>\n    <Ipf_Conf xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" xsi:type=\"l1JobOrderConf\">\n        <Processor_Name>SIR1LRM</Processor_Name>\n        <Version>7.2</Version>\n        <Order_Type>OFFL</Order_Type>\n        <Logging_Level>INFO</Logging_Level>\n        <Test>false</Test>\n        <Troubleshooting>false</Troubleshooting>\n        <Processing_Station>CSRS</Processing_Station>\n        <Sensing_Time>\n            <Start>20240116_001507000000</Start>\n            <Stop>20240116_002607000000</Stop>\n        </Sensing_Time>\n        <Config_Files>\n            <Geophysical_Constants>/app/data/Geophysical_Constants_5.0.xml</Geophysical_Constants>\n        </Config_Files>\n    </Ipf_Conf>\n    <List_of_Ipf_Procs count=\"3\">\n        <Ipf_Proc xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" xsi:type=\"standardJobOrderProc\">\n            <Task_Name>IPF1_PR_LRM</Task_Name>\n            <Task_Version>03.00</Task_Version>\n            <List_of_Inputs count=\"10\">\n                <Input>\n                    <File_Type>STR_ATTREF</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OFFL_STR_ATTREF_20240115T215523_20240117T002322_E001/CS_OFFL_STR_ATTREF_20240115T215523_20240117T002322_E001.EEF</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OFFL_STR_ATTREF_20240115T215523_20240117T002322_E001/CS_OFFL_STR_ATTREF_20240115T215523_20240117T002322_E001.EEF</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>SIR1LRM_0_</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_SIR1LRM_0__20240116T001507_20240116T002607_0001/CS_OPER_SIR1LRM_0__20240116T001507_20240116T002607_0001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_SIR1LRM_0__20240116T001507_20240116T002607_0001/CS_OPER_SIR1LRM_0__20240116T001507_20240116T002607_0001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>MPL_ORBREF</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_MPL_ORBREF_20231016T000138_20241226T021206_0001/CS_OPER_MPL_ORBREF_20231016T000138_20241226T021206_0001.EEF</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_MPL_ORBREF_20231016T000138_20241226T021206_0001/CS_OPER_MPL_ORBREF_20231016T000138_20241226T021206_0001.EEF</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>MPL_ORBPRE</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_MPL_ORBPRE_20240112T001000_20240211T001000_0001.EEF</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_MPL_ORBPRE_20240112T001000_20240211T001000_0001.EEF</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_ORBDOR</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_ORBDOR_20240115T215523_20240117T002323_F001/CS_OPER_AUX_ORBDOR_20240115T215523_20240117T002323_F001.EEF</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001007000000</Start>\n                            <Stop>20240116_003107000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_ORBDOR_20240115T215523_20240117T002323_F001/CS_OPER_AUX_ORBDOR_20240115T215523_20240117T002323_F001.EEF</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_DORUSO</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_DORUSO_20100411T040029_20240216T044229_0001/CS_OPER_AUX_DORUSO_20100411T040029_20240216T044229_0001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_DORUSO_20100411T040029_20240216T044229_0001/CS_OPER_AUX_DORUSO_20100411T040029_20240216T044229_0001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_IPFDBA</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_IPFDBA_20100701T000000_99999999T999999_0003.EEF</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_IPFDBA_20100701T000000_99999999T999999_0003.EEF</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_IPFDBB</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_IPFDBB_20100701T000000_99999999T999999_0003.EEF</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_IPFDBB_20100701T000000_99999999T999999_0003.EEF</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>SIR_SICC1B</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OFFL_SIR_SICC1B_20240115T192149_20240115T192302_E001/CS_OFFL_SIR_SICC1B_20240115T192149_20240115T192302_E001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OFFL_SIR_SICC1B_20240115T192149_20240115T192302_E001/CS_OFFL_SIR_SICC1B_20240115T192149_20240115T192302_E001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>SIR1LRC11B</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OFFL_SIR1LRC11B_20240115T175108_20240115T175111_E001/CS_OFFL_SIR1LRC11B_20240115T175108_20240115T175111_E001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OFFL_SIR1LRC11B_20240115T175108_20240115T175111_E001/CS_OFFL_SIR1LRC11B_20240115T175108_20240115T175111_E001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n            </List_of_Inputs>\n            <List_of_Outputs count=\"1\">\n                <Output mandatory=\"true\">\n                    <File_Type>INT1LRM_FR</File_Type>\n                    <File_Name_Type>Stem</File_Name_Type>\n                    <File_Name>/app/workdir/154/CS_OPER_INT1LRM_FR_20240116T001507_20240116T002607_0001</File_Name>\n                </Output>\n            </List_of_Outputs>\n            <Breakpoint xsi:type=\"standardJobOrderBreakpoint\">\n                <List_of_Brk_Files count=\"0\"/>\n                <Enable>OFF</Enable>\n            </Breakpoint>\n        </Ipf_Proc>\n        <Ipf_Proc xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" xsi:type=\"standardJobOrderProc\">\n            <Task_Name>IPF1_LRMP</Task_Name>\n            <Task_Version>03.00</Task_Version>\n            <List_of_Inputs count=\"5\">\n                <Input>\n                    <File_Type>INT1LRM_FR</File_Type>\n                    <File_Name_Type>Stem</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_INT1LRM_FR_20240116T001507_20240116T002607_0001</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_INT1LRM_FR_20240116T001507_20240116T002607_0001</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_IPFDBA</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_IPFDBA_20100701T000000_99999999T999999_0003.EEF</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_IPFDBA_20100701T000000_99999999T999999_0003.EEF</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_IPFDBB</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_IPFDBB_20100701T000000_99999999T999999_0003.EEF</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_IPFDBB_20100701T000000_99999999T999999_0003.EEF</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>MPL_ORBPRE</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_MPL_ORBPRE_20240112T001000_20240211T001000_0001.EEF</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_MPL_ORBPRE_20240112T001000_20240211T001000_0001.EEF</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>SIR1SAC21B</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OFFL_SIR1SAC21B_20240121T123318_20240121T123540_E001/CS_OFFL_SIR1SAC21B_20240121T123318_20240121T123540_E001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OFFL_SIR1SAC21B_20240121T123318_20240121T123540_E001/CS_OFFL_SIR1SAC21B_20240121T123318_20240121T123540_E001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n            </List_of_Inputs>\n            <List_of_Outputs count=\"1\">\n                <Output mandatory=\"true\">\n                    <File_Type>INT_LRM_1B</File_Type>\n                    <File_Name_Type>Stem</File_Name_Type>\n                    <File_Name>/app/workdir/154/CS_OPER_INT_LRM_1B_20240116T001507_20240116T002607_0001</File_Name>\n                </Output>\n            </List_of_Outputs>\n            <Breakpoint xsi:type=\"standardJobOrderBreakpoint\">\n                <List_of_Brk_Files count=\"0\"/>\n                <Enable>OFF</Enable>\n            </Breakpoint>\n        </Ipf_Proc>\n        <Ipf_Proc xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" xsi:type=\"standardJobOrderProc\">\n            <Task_Name>IPF1_PP_LRM</Task_Name>\n            <Task_Version>03.01</Task_Version>\n            <List_of_Inputs count=\"31\">\n                <Input>\n                    <File_Type>INT1LRM_FR</File_Type>\n                    <File_Name_Type>Stem</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_INT1LRM_FR_20240116T001507_20240116T002607_0001</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_INT1LRM_FR_20240116T001507_20240116T002607_0001</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>INT_LRM_1B</File_Type>\n                    <File_Name_Type>Stem</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_INT_LRM_1B_20240116T001507_20240116T002607_0001</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_INT_LRM_1B_20240116T001507_20240116T002607_0001</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>MPL_ORBREF</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_MPL_ORBREF_20231016T000138_20241226T021206_0001/CS_OPER_MPL_ORBREF_20231016T000138_20241226T021206_0001.EEF</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_MPL_ORBREF_20231016T000138_20241226T021206_0001/CS_OPER_MPL_ORBREF_20231016T000138_20241226T021206_0001.EEF</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>MPL_ORBPRE</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_MPL_ORBPRE_20240112T001000_20240211T001000_0001.EEF</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_MPL_ORBPRE_20240112T001000_20240211T001000_0001.EEF</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_ORBDOR</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_ORBDOR_20240115T215523_20240117T002323_F001/CS_OPER_AUX_ORBDOR_20240115T215523_20240117T002323_F001.EEF</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001007000000</Start>\n                            <Stop>20240116_003107000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_ORBDOR_20240115T215523_20240117T002323_F001/CS_OPER_AUX_ORBDOR_20240115T215523_20240117T002323_F001.EEF</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_IPFDBA</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_IPFDBA_20100701T000000_99999999T999999_0003.EEF</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_IPFDBA_20100701T000000_99999999T999999_0003.EEF</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_IPFDBB</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_IPFDBB_20100701T000000_99999999T999999_0003.EEF</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_IPFDBB_20100701T000000_99999999T999999_0003.EEF</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_OCTIDE</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_OCTIDE_00000000T000000_99999999T999999_0003/CS_OPER_AUX_OCTIDE_00000000T000000_99999999T999999_0003.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_OCTIDE_00000000T000000_99999999T999999_0003/CS_OPER_AUX_OCTIDE_00000000T000000_99999999T999999_0003.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_TDLOAD</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_TDLOAD_00000000T000000_99999999T999999_0003/CS_OPER_AUX_TDLOAD_00000000T000000_99999999T999999_0003.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_TDLOAD_00000000T000000_99999999T999999_0003/CS_OPER_AUX_TDLOAD_00000000T000000_99999999T999999_0003.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_POLLOC</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_POLLOC_19870101T000000_20250110T000000_0005/CS_OPER_AUX_POLLOC_19870101T000000_20250110T000000_0005.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_POLLOC_19870101T000000_20250110T000000_0005/CS_OPER_AUX_POLLOC_19870101T000000_20250110T000000_0005.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_SURFPS</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"2\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_SURFPS_20240116T060000_20240116T060000_0001/CS_OPER_AUX_SURFPS_20240116T060000_20240116T060000_0001.DBL</File_Name>\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_SURFPS_20240116T000000_20240116T000000_0001/CS_OPER_AUX_SURFPS_20240116T000000_20240116T000000_0001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"2\">\n                        <Time_Interval>\n                            <Start>20240115_181507000000</Start>\n                            <Stop>20240116_062607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_SURFPS_20240116T060000_20240116T060000_0001/CS_OPER_AUX_SURFPS_20240116T060000_20240116T060000_0001.DBL</File_Name>\n                        </Time_Interval>\n                        <Time_Interval>\n                            <Start>20240115_181507000000</Start>\n                            <Stop>20240116_062607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_SURFPS_20240116T000000_20240116T000000_0001/CS_OPER_AUX_SURFPS_20240116T000000_20240116T000000_0001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_SEAMPS</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"2\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_SEAMPS_20240116T000000_20240116T000000_0001/CS_OPER_AUX_SEAMPS_20240116T000000_20240116T000000_0001.DBL</File_Name>\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_SEAMPS_20240116T060000_20240116T060000_0001/CS_OPER_AUX_SEAMPS_20240116T060000_20240116T060000_0001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"2\">\n                        <Time_Interval>\n                            <Start>20240115_181507000000</Start>\n                            <Stop>20240116_062607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_SEAMPS_20240116T000000_20240116T000000_0001/CS_OPER_AUX_SEAMPS_20240116T000000_20240116T000000_0001.DBL</File_Name>\n                        </Time_Interval>\n                        <Time_Interval>\n                            <Start>20240115_181507000000</Start>\n                            <Stop>20240116_062607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_SEAMPS_20240116T060000_20240116T060000_0001/CS_OPER_AUX_SEAMPS_20240116T060000_20240116T060000_0001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_WETTRP</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"2\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_WETTRP_20240116T060000_20240116T060000_0001/CS_OPER_AUX_WETTRP_20240116T060000_20240116T060000_0001.DBL</File_Name>\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_WETTRP_20240116T000000_20240116T000000_0001/CS_OPER_AUX_WETTRP_20240116T000000_20240116T000000_0001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"2\">\n                        <Time_Interval>\n                            <Start>20240115_181507000000</Start>\n                            <Stop>20240116_062607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_WETTRP_20240116T060000_20240116T060000_0001/CS_OPER_AUX_WETTRP_20240116T060000_20240116T060000_0001.DBL</File_Name>\n                        </Time_Interval>\n                        <Time_Interval>\n                            <Start>20240115_181507000000</Start>\n                            <Stop>20240116_062607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_WETTRP_20240116T000000_20240116T000000_0001/CS_OPER_AUX_WETTRP_20240116T000000_20240116T000000_0001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_MOG_2D</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"2\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_MOG_2D_20240116T060000_20240116T060000_0001/CS_OPER_AUX_MOG_2D_20240116T060000_20240116T060000_0001.DBL</File_Name>\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_MOG_2D_20240116T000000_20240116T000000_0001/CS_OPER_AUX_MOG_2D_20240116T000000_20240116T000000_0001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"2\">\n                        <Time_Interval>\n                            <Start>20240115_181507000000</Start>\n                            <Stop>20240116_062607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_MOG_2D_20240116T060000_20240116T060000_0001/CS_OPER_AUX_MOG_2D_20240116T060000_20240116T060000_0001.DBL</File_Name>\n                        </Time_Interval>\n                        <Time_Interval>\n                            <Start>20240115_181507000000</Start>\n                            <Stop>20240116_062607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_MOG_2D_20240116T000000_20240116T000000_0001/CS_OPER_AUX_MOG_2D_20240116T000000_20240116T000000_0001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_U_WIND</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"2\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_U_WIND_20240116T060000_20240116T060000_0001/CS_OPER_AUX_U_WIND_20240116T060000_20240116T060000_0001.DBL</File_Name>\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_U_WIND_20240116T000000_20240116T000000_0001/CS_OPER_AUX_U_WIND_20240116T000000_20240116T000000_0001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"2\">\n                        <Time_Interval>\n                            <Start>20240115_181507000000</Start>\n                            <Stop>20240116_062607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_U_WIND_20240116T060000_20240116T060000_0001/CS_OPER_AUX_U_WIND_20240116T060000_20240116T060000_0001.DBL</File_Name>\n                        </Time_Interval>\n                        <Time_Interval>\n                            <Start>20240115_181507000000</Start>\n                            <Stop>20240116_062607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_U_WIND_20240116T000000_20240116T000000_0001/CS_OPER_AUX_U_WIND_20240116T000000_20240116T000000_0001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_V_WIND</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"2\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_V_WIND_20240116T000000_20240116T000000_0001/CS_OPER_AUX_V_WIND_20240116T000000_20240116T000000_0001.DBL</File_Name>\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_V_WIND_20240116T060000_20240116T060000_0001/CS_OPER_AUX_V_WIND_20240116T060000_20240116T060000_0001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"2\">\n                        <Time_Interval>\n                            <Start>20240115_181507000000</Start>\n                            <Stop>20240116_062607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_V_WIND_20240116T000000_20240116T000000_0001/CS_OPER_AUX_V_WIND_20240116T000000_20240116T000000_0001.DBL</File_Name>\n                        </Time_Interval>\n                        <Time_Interval>\n                            <Start>20240115_181507000000</Start>\n                            <Stop>20240116_062607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_V_WIND_20240116T060000_20240116T060000_0001/CS_OPER_AUX_V_WIND_20240116T060000_20240116T060000_0001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_ALTGRD</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_ALTGRD_20110504T100000_20301231T235959_0003/CS_OPER_AUX_ALTGRD_20110504T100000_20301231T235959_0003.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_ALTGRD_20110504T100000_20301231T235959_0003/CS_OPER_AUX_ALTGRD_20110504T100000_20301231T235959_0003.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_IONGIM</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_IONGIM_20240116T000000_20240116T235959_0001/CS_OPER_AUX_IONGIM_20240116T000000_20240116T235959_0001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_IONGIM_20240116T000000_20240116T235959_0001/CS_OPER_AUX_IONGIM_20240116T000000_20240116T235959_0001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_SUNACT</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_SUNACT_19910101T000000_20250101T000000_0001/CS_OPER_AUX_SUNACT_19910101T000000_20250101T000000_0001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_SUNACT_19910101T000000_20250101T000000_0001/CS_OPER_AUX_SUNACT_19910101T000000_20250101T000000_0001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_DIPMAP</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_DIPMAP_00000000T000000_99999999T999999_0002/CS_OPER_AUX_DIPMAP_00000000T000000_99999999T999999_0002.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_DIPMAP_00000000T000000_99999999T999999_0002/CS_OPER_AUX_DIPMAP_00000000T000000_99999999T999999_0002.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_MICOEF</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_MICOEF_00000000T000000_99999999T999999_0002/CS_OPER_AUX_MICOEF_00000000T000000_99999999T999999_0002.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_MICOEF_00000000T000000_99999999T999999_0002/CS_OPER_AUX_MICOEF_00000000T000000_99999999T999999_0002.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_LS_MAP</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_LS_MAP_00000000T000000_99999999T999999_0002/CS_OPER_AUX_LS_MAP_00000000T000000_99999999T999999_0002.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_LS_MAP_00000000T000000_99999999T999999_0002/CS_OPER_AUX_LS_MAP_00000000T000000_99999999T999999_0002.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_CARTWR</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_CARTWR_00000000T000000_99999999T999999_0002/CS_OPER_AUX_CARTWR_00000000T000000_99999999T999999_0002.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_CARTWR_00000000T000000_99999999T999999_0002/CS_OPER_AUX_CARTWR_00000000T000000_99999999T999999_0002.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_PRSS00</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_PRSS00_00000000T000000_99999999T999999_0001/CS_OPER_AUX_PRSS00_00000000T000000_99999999T999999_0001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_PRSS00_00000000T000000_99999999T999999_0001/CS_OPER_AUX_PRSS00_00000000T000000_99999999T999999_0001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_PRSS06</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_PRSS06_00000000T000000_99999999T999999_0001/CS_OPER_AUX_PRSS06_00000000T000000_99999999T999999_0001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_PRSS06_00000000T000000_99999999T999999_0001/CS_OPER_AUX_PRSS06_00000000T000000_99999999T999999_0001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_PRSS12</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_PRSS12_00000000T000000_99999999T999999_0001/CS_OPER_AUX_PRSS12_00000000T000000_99999999T999999_0001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_PRSS12_00000000T000000_99999999T999999_0001/CS_OPER_AUX_PRSS12_00000000T000000_99999999T999999_0001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_PRSS18</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_PRSS18_00000000T000000_99999999T999999_0001/CS_OPER_AUX_PRSS18_00000000T000000_99999999T999999_0001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_PRSS18_00000000T000000_99999999T999999_0001/CS_OPER_AUX_PRSS18_00000000T000000_99999999T999999_0001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_S1AMPL</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_S1AMPL_00000000T000000_99999999T999999_0001/CS_OPER_AUX_S1AMPL_00000000T000000_99999999T999999_0001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_S1AMPL_00000000T000000_99999999T999999_0001/CS_OPER_AUX_S1AMPL_00000000T000000_99999999T999999_0001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_S2AMPL</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_S2AMPL_00000000T000000_99999999T999999_0001/CS_OPER_AUX_S2AMPL_00000000T000000_99999999T999999_0001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_S2AMPL_00000000T000000_99999999T999999_0001/CS_OPER_AUX_S2AMPL_00000000T000000_99999999T999999_0001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_S1PHAS</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_S1PHAS_00000000T000000_99999999T999999_0001/CS_OPER_AUX_S1PHAS_00000000T000000_99999999T999999_0001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_S1PHAS_00000000T000000_99999999T999999_0001/CS_OPER_AUX_S1PHAS_00000000T000000_99999999T999999_0001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_S2PHAS</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/154/CS_OPER_AUX_S2PHAS_00000000T000000_99999999T999999_0001/CS_OPER_AUX_S2PHAS_00000000T000000_99999999T999999_0001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/154/CS_OPER_AUX_S2PHAS_00000000T000000_99999999T999999_0001/CS_OPER_AUX_S2PHAS_00000000T000000_99999999T999999_0001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n            </List_of_Inputs>\n            <List_of_Outputs count=\"2\">\n                <Output mandatory=\"false\">\n                    <File_Type>SIR1LRM_FR</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <File_Name>/app/workdir/154/</File_Name>\n                </Output>\n                <Output mandatory=\"true\">\n                    <File_Type>SIR_LRM_1B</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <File_Name>/app/workdir/154/</File_Name>\n                </Output>\n            </List_of_Outputs>\n            <Breakpoint xsi:type=\"standardJobOrderBreakpoint\">\n                <List_of_Brk_Files count=\"0\"/>\n                <Enable>OFF</Enable>\n            </Breakpoint>\n        </Ipf_Proc>\n    </List_of_Ipf_Procs>\n    <Processor_Conf>\n        <File_Name>/usr/local/ipf1VO2.3/processors/config_files/CS_OPER_PCONF_IPF1_20161001T000000_99999999T000000_0001.XML</File_Name>\n    </Processor_Conf>\n</Ipf_Job_Order>\n"
                    }
          ],
          "outputs": [
                    {
                              "family": "GPOS",
                              "regexp": "/app/workdir/154/^.*SIR1LRM_FR.*$",
                              "oqcCheck": false
                    },
                    {
                              "family": "GPOS",
                              "regexp": "/app/workdir/154/^.*SIR_LRM_1B.*$",
                              "oqcCheck": false
                    }
          ],
          "pools": [
                    {
                              "tasks": [
                                        {
                                                  "binaryPath": "/usr/local/ipf1VO2.3/processors/bin/IPF1_PR_LRM_03_00"
                                        }
                              ]
                    },
                    {
                              "tasks": [
                                        {
                                                  "binaryPath": "/usr/local/ipf1VO2.3/processors/bin/IPF1_LRMP_03_00"
                                        }
                              ]
                    },
                    {
                              "tasks": [
                                        {
                                                  "binaryPath": "/usr/local/ipf1VO2.3/processors/bin/IPF1_PP_LRM_03_01"
                                        }
                              ]
                    }
          ],
          "preparationJob": {
                    "uid": "bae25a05-7b89-4b95-9542-44b380300b05",
                    "creationDate": "2024-10-17T12:00:54.408Z",
                    "rsChainVersion": "",
                    "missionId": "",
                    "satelliteId": "",
                    "keyObjectStorage": "CS_OPER_SIR1LRM_0__20240116T001507_20240116T002607_0001",
                    "storagePath": "NOT_DEFINED",
                    "productFamily": "GPOS",
                    "podName": "cs2-l1lrm-preparation-worker",
                    "allowedActions": [
                              "RESTART"
                    ],
                    "retryCounter": 0,
                    "additionalFields": {},
                    "metadata": {},
                    "demandType": "NOMINAL",
                    "debug": false,
                    "timeliness": "",
                    "executedWorkflowId": null,
                    "catalogEvent": {
                              "uid": "3f40eca8-6793-4cc5-9abf-31d0352c50dd",
                              "creationDate": "2024-09-19T13:38:49.583Z",
                              "rsChainVersion": "1.14.0-rc2",
                              "missionId": "CRYOSAT",
                              "satelliteId": "CRYOSAT",
                              "keyObjectStorage": "CS_OPER_SIR1LRM_0__20240116T001507_20240116T002607_0001",
                              "storagePath": "s3://gpos-all-products/CS_OPER_SIR1LRM_0__20240116T001507_20240116T002607_0001",
                              "productFamily": "GPOS",
                              "podName": "gpos-metadata-3-metadata-extraction-gpos-v3-7dc54cf8bb-92wbp",
                              "allowedActions": [
                                        "RESUBMIT"
                              ],
                              "retryCounter": 0,
                              "additionalFields": {
                                        "stationName": "ALL",
                                        "productSizeByte": 2019961
                              },
                              "metadata": {
                                        "productFamily": "GPOS",
                                        "creationTime": "2024-01-16T04:08:45.000000Z",
                                        "insertionTime": "2024-09-19T13:38:48.658168Z",
                                        "polarisation": null,
                                        "resolution": null,
                                        "productName": "CS_OPER_SIR1LRM_0__20240116T001507_20240116T002607_0001",
                                        "dataTakeId": null,
                                        "validityStopTime": "2024-01-16T00:26:07.000000Z",
                                        "productVersion": "0001",
                                        "platformShortName": "CryoSat",
                                        "startTime": "2024-01-16T00:15:07.000000Z",
                                        "stopTime": "2024-01-16T00:26:07.000000Z",
                                        "productType": "SIR1LRM_0_",
                                        "stac_version": "1.0.0",
                                        "processorSoftware": "L0_Processor",
                                        "productClass": "OPER",
                                        "missionId": "CRYOSAT",
                                        "swathtype": null,
                                        "satelliteId": "CRYOSAT",
                                        "processorVersion": "5.01",
                                        "url": "CS_OPER_SIR1LRM_0__20240116T001507_20240116T002607_0001",
                                        "oqcFlag": "NOT_CHECKED",
                                        "validityStartTime": "2024-01-16T00:15:07.000000Z",
                                        "geometry": {
                                                  "coordinates": [
                                                            [
                                                                      -55.007861999999996,
                                                                      5.359897999999999
                                                            ],
                                                            [
                                                                      -59.627401,
                                                                      45.450505
                                                            ]
                                                  ],
                                                  "type": "LineString"
                                        },
                                        "processMode": "NOMINAL",
                                        "facility": "PDS"
                              },
                              "demandType": "NOMINAL",
                              "debug": false,
                              "timeliness": "",
                              "executedWorkflowId": 21784
                    },
                    "taskTableName": "TaskTable_SIR1LRM-R-1.1.xml",
                    "startTime": "2024-01-16T00:15:07.000000Z",
                    "stopTime": "2024-01-16T00:26:07.000000Z",
                    "processingMode": "NOT_DEFINED",
                    "triggerProducts": [
                              "SIR1LRM_0_",
                              "AUX_DIPMAP",
                              "STR_ATTREF",
                              "AUX_PRSS06",
                              "AUX_U_WIND",
                              "AUX_S1AMPL",
                              "AUX_IPFDBA",
                              "INT1LRM_FR",
                              "AUX_S1PHAS",
                              "AUX_S2AMPL",
                              "AUX_V_WIND",
                              "AUX_WETTRP",
                              "SIR1SAC21B",
                              "AUX_OCTIDE",
                              "AUX_DORUSO",
                              "AUX_PRSS12",
                              "AUX_S2PHAS",
                              "AUX_MICOEF",
                              "AUX_LS_MAP",
                              "SIR_SICC1B",
                              "AUX_PRSS18",
                              "SIR1LRC11B",
                              "AUX_ORBDOR",
                              "AUX_SUNACT",
                              "MPL_ORBPRE",
                              "AUX_IPFDBB",
                              "INT_LRM_1B",
                              "AUX_MOG_2D",
                              "AUX_CARTWR",
                              "AUX_POLLOC",
                              "AUX_SURFPS",
                              "AUX_PRSS00",
                              "AUX_IONGIM",
                              "AUX_ALTGRD",
                              "MPL_ORBREF",
                              "AUX_TDLOAD",
                              "AUX_SEAMPS"
                    ],
                    "level": "GPOS"
          },
          "timedOut": false
        }
    geophysical_constants:
      label: "Geophysical constants"
      type: string?
      default: |
        <?xml version="1.0" encoding="UTF-8"?>
        <Ipf_Const xmlns:a="http://www.acsys.it/schemas/IPF" xmlns:xsi="http://www.w3.org/2000/10/XMLSchema-instance" xsi:schemaLocation="http://www.acsys.it/schemas/IPF Constants.xsd">
            <PI>
                <Description>pi greek</Description>
                <Value unit="unitless">3.141592653589793238</Value>
            </PI>
            <Deg_2_Rad>
                <Description>PI / 180</Description>
                <Value unit="">0.017453292514387740</Value>
            </Deg_2_Rad>
            <C>
                <Description>speed of light in vacuo</Description>
                <Value unit="m/s">2.99792458e8</Value>
            </C>
            <K>
                <Description>Boltzmann Constant</Description>
                <Value unit="J/K">1.380662e-23</Value>
            </K>
            <W>
                <Description>angular speed of Earth rotation</Description>
                <Value unit="rad s^ -1">7.29211585e-5</Value>
            </W>
            <Grav_Accl_Mu>
                <Description>Geocentric Gravitational Constant=g * mass of Earth</Description>
                <Value unit="m^3 * s^-2 ">3.9860044e14</Value>
            </Grav_Accl_Mu>
            <J2>
                <Description>zonal harm. coef. of Earth grav. potential
                </Description>
                <Value unit=" ">1082.65e-16</Value>
            </J2>
            <J3>
                <Description>zonal harm. coef. of Earth grav. potential</Description>
                <Value unit="">-2.543e-6</Value>
            </J3>
            <J4>
                <Description>zonal harm. coef. of Earth grav. potential</Description>
                <Value unit="">-1.6715e-6
                </Value>
            </J4>
            <Ellipsoid>
                <Description>Name of reference ellipsoid</Description>
                <Value unit="">WGS84</Value>
            </Ellipsoid>
            <R_Equator>
                <Description>semi-major axis of reference ellipsoid
                </Description>
                <Value unit="Metres">6378137.000</Value>
            </R_Equator>
            <R_Pole>
                <Description>semi-minor axis of reference ellipsoid</Description>
                <Value unit="Metres">6356752.3142
                </Value>
            </R_Pole>
            <Flattening>
                <Description>flattening of reference ellipsoid</Description>
                <Value unit="unitless">0.0033528106647</Value>
            </Flattening>
            <R_Mean>
                <Description>Mean Earth Radius</Description>
                <Value unit="Metres">6367444.657
                </Value>
            </R_Mean>
            <H_Mean>
                <Description>Mean Altitude</Description>
                <Value unit="Metres">730000
                </Value>
            </H_Mean>
            <Sec_In_Day>
                <Description>Seconds in a day</Description>
                <Value unit="sec">86400</Value>
            </Sec_In_Day>
        </Ipf_Const>

  steps:
    generate_job_order:
      run: "#GenerateJobOrder"
      in:
        preparation_event: preparation_event
      out:
        - logs
        - job_order
        - patched_preparation_event
        - ipf_workdir
    download_inputs:
      run: "#DownloadInputs"
      in:
        patched_preparation_event:
          source: generate_job_order/patched_preparation_event
        ipf_workdir:
          source: generate_job_order/ipf_workdir
      out:
        - logs
        # Outputs of type Directory is not yet supported.
        - ipf_workdir
    ipf_pr_lrm:
      run: "#IPF1_PR_LRM"
      in:
        job_order:
          source: generate_job_order/job_order
        geophysical_constants: geophysical_constants
        # The working directory will be mounted in read-only mode,
        # which means that it cannot be used to pass the generated
        # data products from one step to another.
        # These files needs to be specified as output/input to be passed
        # from one step to the next.
        ipf_workdir:
          source: download_inputs/ipf_workdir
      out:
        - logs
        - ipf_workdir
    ipf_lrmp:
      run: "#IPF1_LRMP"
      in:
        job_order:
          source: generate_job_order/job_order
        geophysical_constants: geophysical_constants
        # The working directory will be mounted in read-only mode,
        # which means that it cannot be used to pass the generated
        # data products from one step to another.
        # These files needs to be specified as output/input to be passed
        # from one step to the next.
        ipf_workdir:
          source: ipf_pr_lrm/ipf_workdir
      out:
        - logs
        - ipf_workdir
    ipf_pp_lrm:
      run: "#IPF1_PP_LRM"
      in:
        job_order:
          source: generate_job_order/job_order
        geophysical_constants: geophysical_constants
        # The working directory will be mounted in read-only mode,
        # which means that it cannot be used to pass the generated
        # data products from one step to another.
        # These files needs to be specified as output/input to be passed
        # from one step to the next.
        ipf_workdir:
          source: ipf_lrmp/ipf_workdir
      out:
        - logs
        - ipf_workdir
    upload:
      run: "#Upload"
      in:
        job_order:
          source: generate_job_order/job_order
        ipf_workdir:
          source: ipf_pp_lrm/ipf_workdir
      out:
        - logs
        # Outputs of type Directory is not yet supported.
        - report

  outputs:
    # Logs are always expected to be produced,
    # thus they are listed first, as other outputs may
    # not be present in case of failures.
    generate_job_order_logs:
      type: File
      outputSource: generate_job_order/logs
    download_logs:
      type: File
      outputSource: download_inputs/logs
    ipf_pr_logs:
      type: File
      outputSource: ipf_pr_lrm/logs
    ipf_lrmp_logs:
      type: File
      outputSource: ipf_lrmp/logs
    ipf_pp_logs:
      type: File
      outputSource: ipf_pp_lrm/logs
    upload_logs:
      type: File
      outputSource: upload/logs
    job_order:
      type: File
      outputSource: generate_job_order/job_order
    patched_preparation_event:
      type: File
      outputSource: generate_job_order/patched_preparation_event
    # The upload step is not expected to update the ipf workdir
    ipf_workdir:
      type: Directory
      outputSource: ipf_pp_lrm/ipf_workdir
    upload_report:
      type: File
      outputSource: upload/report

- class: CommandLineTool
  id: GenerateJobOrder
  s:softwareVersion: 0.0.1
  baseCommand: /bin/bash
  requirements:
    InlineJavascriptRequirement: {}
    DockerRequirement:
      dockerPull: 643vlk6z.gra7.container-registry.ovh.net/space_applications/gpos/mock-app:latest
  arguments:
    - valueFrom: "/generateJobOrder.bash"
  stdout: generateJobOrder.logs
  inputs:
    preparation_event:
      label: "Input preparation event"
      doc: Processing chain input event
      type: string?
      default: "Some default value"
      inputBinding:
        position: 1
  outputs:
    logs:
      type: stdout
    job_order:
      type: File
      outputBinding:
        glob: "JobOrder*.xml"
    patched_preparation_event:
      type: File
      outputBinding:
        glob: "preparation-event.json"
    ipf_workdir:
      type: Directory
      outputBinding:
        glob: "ipf-workdir"

- class: CommandLineTool
  id: DownloadInputs
  s:softwareVersion: 0.0.1
  baseCommand: /app/start.sh
  requirements:
    InlineJavascriptRequirement: {}
    DockerRequirement:
      dockerPull: 643vlk6z.gra7.container-registry.ovh.net/space_applications/gpos/downloader:latest
    InitialWorkDirRequirement:
      listing:
        - entry: $(inputs.ipf_workdir)
          writable: true
  stdout: download.logs
  inputs:
    patched_preparation_event:
      label: "Patched preparation event"
      doc: "Processing chain input event (patched)"
      type: File
      inputBinding:
        position: 1
    # Omit the binding to not include the working directory to the command line
    ipf_workdir:
      type: Directory
  outputs:
    logs:
      type: stdout
    ipf_workdir:
      type: Directory
      outputBinding:
        glob: "ipf-workdir"

- class: CommandLineTool
  id: IPF1_PR_LRM
  s:softwareVersion: 0.0.1
  baseCommand: /usr/local/ipf1VO2.3/processors/bin/IPF1_PR_LRM_03_00
  stdout: ipf_pr_lrm.logs
  requirements:
    InitialWorkDirRequirement:
      listing:
        - entryname: "Geophysical_Constants_5.0.xml"
          entry: $(inputs.geophysical_constants)
        - entry: $(inputs.ipf_workdir)
          writable: true
    InlineJavascriptRequirement: {}
    DockerRequirement:
      dockerPull: 643vlk6z.gra7.container-registry.ovh.net/space_applications/gpos/ipf1:latest
  inputs:
    job_order:
      label: "Input job order"
      doc: "Input job order"
      type: File
      inputBinding:
        position: 1
    # Omit the binding to not include the working directory to the command line
    ipf_workdir:
      type: Directory
    # Omit the binding to not include the working directory to the command line
    geophysical_constants:
      label: "Geophysical constants"
      doc: "Geophysical constants"
      type: string?
      default: "Geophysical constants"
  outputs:
    logs:
      type: stdout
    ipf_workdir:
      type: Directory
      outputBinding:
        glob: "ipf-workdir"

- class: CommandLineTool
  id: IPF1_LRMP
  s:softwareVersion: 0.0.1
  baseCommand: /usr/local/ipf1VO2.3/processors/bin/IPF1_LRMP_03_00
  requirements:
    InitialWorkDirRequirement:
      listing:
        - entryname: "Geophysical_Constants_5.0.xml"
          entry: $(inputs.geophysical_constants)
        - entry: $(inputs.ipf_workdir)
          writable: true
    InlineJavascriptRequirement: {}
    DockerRequirement:
      dockerPull: 643vlk6z.gra7.container-registry.ovh.net/space_applications/gpos/ipf1:latest
  stdout: ipf_lrmp.logs
  inputs:
    job_order:
      label: "Input job order"
      doc: "Input job order"
      type: File
      inputBinding:
        position: 1
    # Omit the binding to not include the working directory to the command line
    ipf_workdir:
      type: Directory
    # Omit the binding to not include the working directory to the command line
    geophysical_constants:
      label: "Geophysical constants"
      doc: "Geophysical constants"
      type: string?
      default: "Geophysical constants"
  outputs:
    logs:
      type: stdout
    ipf_workdir:
      type: Directory
      outputBinding:
        glob: "ipf-workdir"

- class: CommandLineTool
  id: IPF1_PP_LRM
  s:softwareVersion: 0.0.1
  baseCommand: /usr/local/ipf1VO2.3/processors/bin/IPF1_PP_LRM_03_01
  requirements:
    InitialWorkDirRequirement:
      listing:
        - entryname: "Geophysical_Constants_5.0.xml"
          entry: $(inputs.geophysical_constants)
        - entry: $(inputs.ipf_workdir)
          writable: true
    InlineJavascriptRequirement: {}
    DockerRequirement:
      dockerPull: 643vlk6z.gra7.container-registry.ovh.net/space_applications/gpos/ipf1:latest
  stdout: ipf_pp_lrm.logs
  inputs:
    job_order:
      label: "Input job order"
      doc: "Input job order"
      type: File
      inputBinding:
        position: 1
    # Omit the binding to not include the working directory to the command line
    ipf_workdir:
      type: Directory
    # Omit the binding to not include the working directory to the command line
    geophysical_constants:
      label: "Geophysical constants"
      doc: "Geophysical constants"
      type: string?
      default: "Geophysical constants"
  outputs:
    logs:
      type: stdout
    ipf_workdir:
      type: Directory
      outputBinding:
        glob: "ipf-workdir"

- class: CommandLineTool
  id: Upload
  s:softwareVersion: 0.0.1
  baseCommand: /bin/bash
  requirements:
    InitialWorkDirRequirement:
      listing:
        - entry: $(inputs.ipf_workdir)
          writable: true
    InlineJavascriptRequirement: {}
    DockerRequirement:
      dockerPull: 643vlk6z.gra7.container-registry.ovh.net/space_applications/gpos/mock-app:latest

  # Entry point
  arguments:
    - valueFrom: "/upload.bash"
  stdout: upload.logs
  inputs:
    job_order:
      label: "Input job order"
      doc: "Input job order"
      type: File
      inputBinding:
        position: 1
    # Omit the binding to not include the working directory to the command line
    ipf_workdir:
      type: Directory
  outputs:
    logs:
      type: stdout
    report:
      type: File
      outputBinding:
        glob: "upload-report.txt"

$namespaces:
  s: https://schema.org/
$schemas:
  - https://schema.org/version/latest/schemaorg-current-https.rdf
  - https://schema.org/version/latest/schemaorg-current-http.rdf
