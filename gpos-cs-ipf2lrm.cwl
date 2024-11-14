#!/usr/bin/env cwl-runner
cwlVersion: v1.0
$graph:
- class: Workflow
  id: gpos_cs_lrm2_workflow
  s:softwareVersion: 0.1.0
  label: GPOS CS LRM2 workflow
  doc: GPOS CS LRM2 CWL workflow
  s:keywords: GPOS, Cryosat, LRM2, PoC

  requirements:
    ScatterFeatureRequirement: {}
    DockerRequirement:
      dockerOutputDirectory: /gpos/workdir

  inputs:
    preparation_event:
      label: "Preparation event"
      type: string?
      default: |
        {"uid":"11db801b-86a9-41b8-b668-1c55cac12d2d","creationDate":"2024-11-13T08:48:41.793Z","rsChainVersion":"0.0.1","missionId":"CRYOSAT","satelliteId":"","keyObjectStorage":"CS_OFFL_SIR_LRM_1B_20240116T001507_20240116T002607_E001","storagePath":"NOT_DEFINED","productFamily":"GPOS","podName":"cs2-l2lrm-preparation-worker","allowedActions":["RESTART","RESUBMIT"],"retryCounter":0,"additionalFields":{"t0PdgsDate":"2024-09-24T09:50:27.000000Z"},"metadata":{},"demandType":"NOMINAL","debug":false,"timeliness":"","executedWorkflowId":341,"productProcessMode":"NOMINAL","workDirectory":"/app/workdir/225/","jobOrder":"/app/workdir/225/JobOrder.225.xml","etadMode":"","inputs":[{"family":"GPOS","localPath":"/app/workdir/225/CS_OFFL_SIR_LRM_1B_20240116T001507_20240116T002607_E001","contentRef":"CS_OFFL_SIR_LRM_1B_20240116T001507_20240116T002607_E001"},{"family":"AUXILIARY_FILE","localPath":"/app/workdir/225/CS_OPER_AUX_IPFDBA_20100701T000000_99999999T999999_0003.EEF","contentRef":"CS_OPER_AUX_IPFDBA_20100701T000000_99999999T999999_0003.EEF"},{"family":"AUXILIARY_FILE","localPath":"/app/workdir/225/CS_OPER_AUX_IPFDBB_20100701T000000_99999999T999999_0003.EEF","contentRef":"CS_OPER_AUX_IPFDBB_20100701T000000_99999999T999999_0003.EEF"},{"family":"AUXILIARY_FILE","localPath":"/app/workdir/225/CS_OPER_AUX_WNDCHE_00000000T000000_99999999T999999_0001","contentRef":"CS_OPER_AUX_WNDCHE_00000000T000000_99999999T999999_0001"},{"family":"AUXILIARY_FILE","localPath":"/app/workdir/225/CS_OPER_AUX_MSSURF_00000000T000000_99999999T999999_0007","contentRef":"CS_OPER_AUX_MSSURF_00000000T000000_99999999T999999_0007"},{"family":"AUXILIARY_FILE","localPath":"/app/workdir/225/CS_OPER_AUX_LS_MAP_00000000T000000_99999999T999999_0002","contentRef":"CS_OPER_AUX_LS_MAP_00000000T000000_99999999T999999_0002"},{"family":"AUXILIARY_FILE","localPath":"/app/workdir/225/CS_OPER_AUX_SLPMSL_00000000T000000_99999999T999999_0007","contentRef":"CS_OPER_AUX_SLPMSL_00000000T000000_99999999T999999_0007"},{"family":"AUXILIARY_FILE","localPath":"/app/workdir/225/CS_OPER_AUX_GEOID__00000000T000000_99999999T999999_0002","contentRef":"CS_OPER_AUX_GEOID__00000000T000000_99999999T999999_0002"},{"family":"AUXILIARY_FILE","localPath":"/app/workdir/225/CS_OPER_AUX_SSBIAS_00000000T000000_99999999T999999_0003","contentRef":"CS_OPER_AUX_SSBIAS_00000000T000000_99999999T999999_0003"},{"family":"AUXILIARY_FILE","localPath":"/app/workdir/225/CS_OPER_AUX_ODLE___00000000T000000_99999999T999999_0002","contentRef":"CS_OPER_AUX_ODLE___00000000T000000_99999999T999999_0002"},{"family":"AUXILIARY_FILE","localPath":"/app/workdir/225/CS_OPER_MPL_ORBREF_20231016T000138_20241226T021206_0001","contentRef":"CS_OPER_MPL_ORBREF_20231016T000138_20241226T021206_0001"},{"family":"AUXILIARY_FILE","localPath":"/app/workdir/225/CS_OPER_MPL_ORBPRE_20240112T001000_20240211T001000_0001.EEF","contentRef":"CS_OPER_MPL_ORBPRE_20240112T001000_20240211T001000_0001.EEF"},{"family":"AUXILIARY_FILE","localPath":"/app/workdir/225/CS_OPER_AUX_ORBDOR_20240115T215523_20240117T002323_F001","contentRef":"CS_OPER_AUX_ORBDOR_20240115T215523_20240117T002323_F001"},{"family":"JOB_ORDER","localPath":"/app/workdir/225/JobOrder.225.xml","contentRef":"<Ipf_Job_Order>\n    <Ipf_Conf xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" xsi:type=\"l1JobOrderConf\">\n        <Processor_Name>IPF2LRM</Processor_Name>\n        <Version>7.1</Version>\n        <Order_Type>OFFL</Order_Type>\n        <Logging_Level>INFO</Logging_Level>\n        <Test>false</Test>\n        <Troubleshooting>false</Troubleshooting>\n        <Processing_Station>CSRS</Processing_Station>\n        <Sensing_Time>\n            <Start>20240116_001507000000</Start>\n            <Stop>20240116_002607000000</Stop>\n        </Sensing_Time>\n        <Config_Files>\n            <Geophysical_Constants>/app/data/Geophysical_Constants_5.0.xml</Geophysical_Constants>\n        </Config_Files>\n    </Ipf_Conf>\n    <List_of_Ipf_Procs count=\"2\">\n        <Ipf_Proc xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" xsi:type=\"standardJobOrderProc\">\n            <Task_Name>IPF2_LRM</Task_Name>\n            <Task_Version>01.16</Task_Version>\n            <List_of_Inputs count=\"10\">\n                <Input>\n                    <File_Type>SIR_LRM_1B</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/225/CS_OFFL_SIR_LRM_1B_20240116T001507_20240116T002607_E001/CS_OFFL_SIR_LRM_1B_20240116T001507_20240116T002607_E001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/225/CS_OFFL_SIR_LRM_1B_20240116T001507_20240116T002607_E001/CS_OFFL_SIR_LRM_1B_20240116T001507_20240116T002607_E001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_IPFDBA</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/225/CS_OPER_AUX_IPFDBA_20100701T000000_99999999T999999_0003.EEF</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/225/CS_OPER_AUX_IPFDBA_20100701T000000_99999999T999999_0003.EEF</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_IPFDBB</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/225/CS_OPER_AUX_IPFDBB_20100701T000000_99999999T999999_0003.EEF</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/225/CS_OPER_AUX_IPFDBB_20100701T000000_99999999T999999_0003.EEF</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_WNDCHE</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/225/CS_OPER_AUX_WNDCHE_00000000T000000_99999999T999999_0001/CS_OPER_AUX_WNDCHE_00000000T000000_99999999T999999_0001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/225/CS_OPER_AUX_WNDCHE_00000000T000000_99999999T999999_0001/CS_OPER_AUX_WNDCHE_00000000T000000_99999999T999999_0001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_MSSURF</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/225/CS_OPER_AUX_MSSURF_00000000T000000_99999999T999999_0007/CS_OPER_AUX_MSSURF_00000000T000000_99999999T999999_0007.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/225/CS_OPER_AUX_MSSURF_00000000T000000_99999999T999999_0007/CS_OPER_AUX_MSSURF_00000000T000000_99999999T999999_0007.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_LS_MAP</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/225/CS_OPER_AUX_LS_MAP_00000000T000000_99999999T999999_0002/CS_OPER_AUX_LS_MAP_00000000T000000_99999999T999999_0002.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/225/CS_OPER_AUX_LS_MAP_00000000T000000_99999999T999999_0002/CS_OPER_AUX_LS_MAP_00000000T000000_99999999T999999_0002.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_SLPMSL</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/225/CS_OPER_AUX_SLPMSL_00000000T000000_99999999T999999_0007/CS_OPER_AUX_SLPMSL_00000000T000000_99999999T999999_0007.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/225/CS_OPER_AUX_SLPMSL_00000000T000000_99999999T999999_0007/CS_OPER_AUX_SLPMSL_00000000T000000_99999999T999999_0007.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_GEOID_</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/225/CS_OPER_AUX_GEOID__00000000T000000_99999999T999999_0002/CS_OPER_AUX_GEOID__00000000T000000_99999999T999999_0002.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/225/CS_OPER_AUX_GEOID__00000000T000000_99999999T999999_0002/CS_OPER_AUX_GEOID__00000000T000000_99999999T999999_0002.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_SSBIAS</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/225/CS_OPER_AUX_SSBIAS_00000000T000000_99999999T999999_0003/CS_OPER_AUX_SSBIAS_00000000T000000_99999999T999999_0003.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/225/CS_OPER_AUX_SSBIAS_00000000T000000_99999999T999999_0003/CS_OPER_AUX_SSBIAS_00000000T000000_99999999T999999_0003.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_ODLE__</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/225/CS_OPER_AUX_ODLE___00000000T000000_99999999T999999_0002/CS_OPER_AUX_ODLE___00000000T000000_99999999T999999_0002.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/225/CS_OPER_AUX_ODLE___00000000T000000_99999999T999999_0002/CS_OPER_AUX_ODLE___00000000T000000_99999999T999999_0002.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n            </List_of_Inputs>\n            <List_of_Outputs count=\"2\">\n                <Output mandatory=\"true\">\n                    <File_Type>INT_LRM_2_</File_Type>\n                    <File_Name_Type>Stem</File_Name_Type>\n                    <File_Name>/app/workdir/225/CS_OPER_INT_LRM_2__20240116T001507_20240116T002607_0001</File_Name>\n                </Output>\n                <Output mandatory=\"false\">\n                    <File_Type>INT_LRMI2_</File_Type>\n                    <File_Name_Type>Stem</File_Name_Type>\n                    <File_Name>/app/workdir/225/CS_OPER_INT_LRMI2__20240116T001507_20240116T002607_0001</File_Name>\n                </Output>\n            </List_of_Outputs>\n            <Breakpoint xsi:type=\"standardJobOrderBreakpoint\">\n                <List_of_Brk_Files count=\"0\"/>\n                <Enable>OFF</Enable>\n            </Breakpoint>\n        </Ipf_Proc>\n        <Ipf_Proc xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" xsi:type=\"standardJobOrderProc\">\n            <Task_Name>IPF2_POSTPRO</Task_Name>\n            <Task_Version>03.00</Task_Version>\n            <List_of_Inputs count=\"8\">\n                <Input>\n                    <File_Type>SIR_LRM_1B</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/225/CS_OFFL_SIR_LRM_1B_20240116T001507_20240116T002607_E001/CS_OFFL_SIR_LRM_1B_20240116T001507_20240116T002607_E001.DBL</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/225/CS_OFFL_SIR_LRM_1B_20240116T001507_20240116T002607_E001/CS_OFFL_SIR_LRM_1B_20240116T001507_20240116T002607_E001.DBL</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>INT_LRM_2_</File_Type>\n                    <File_Name_Type>Stem</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/225/CS_OPER_INT_LRM_2__20240116T001507_20240116T002607_0001</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/225/CS_OPER_INT_LRM_2__20240116T001507_20240116T002607_0001</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>INT_LRMI2_</File_Type>\n                    <File_Name_Type>Stem</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/225/CS_OPER_INT_LRMI2__20240116T001507_20240116T002607_0001</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/225/CS_OPER_INT_LRMI2__20240116T001507_20240116T002607_0001</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>MPL_ORBREF</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/225/CS_OPER_MPL_ORBREF_20231016T000138_20241226T021206_0001/CS_OPER_MPL_ORBREF_20231016T000138_20241226T021206_0001.EEF</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/225/CS_OPER_MPL_ORBREF_20231016T000138_20241226T021206_0001/CS_OPER_MPL_ORBREF_20231016T000138_20241226T021206_0001.EEF</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>MPL_ORBPRE</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/225/CS_OPER_MPL_ORBPRE_20240112T001000_20240211T001000_0001.EEF</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/225/CS_OPER_MPL_ORBPRE_20240112T001000_20240211T001000_0001.EEF</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_ORBDOR</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/225/CS_OPER_AUX_ORBDOR_20240115T215523_20240117T002323_F001/CS_OPER_AUX_ORBDOR_20240115T215523_20240117T002323_F001.EEF</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001007000000</Start>\n                            <Stop>20240116_003107000000</Stop>\n                            <File_Name>/app/workdir/225/CS_OPER_AUX_ORBDOR_20240115T215523_20240117T002323_F001/CS_OPER_AUX_ORBDOR_20240115T215523_20240117T002323_F001.EEF</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_IPFDBA</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/225/CS_OPER_AUX_IPFDBA_20100701T000000_99999999T999999_0003.EEF</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/225/CS_OPER_AUX_IPFDBA_20100701T000000_99999999T999999_0003.EEF</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n                <Input>\n                    <File_Type>AUX_IPFDBB</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <List_of_File_Names count=\"1\">\n                        <File_Name>/app/workdir/225/CS_OPER_AUX_IPFDBB_20100701T000000_99999999T999999_0003.EEF</File_Name>\n                    </List_of_File_Names>\n                    <List_of_Time_Intervals count=\"1\">\n                        <Time_Interval>\n                            <Start>20240116_001507000000</Start>\n                            <Stop>20240116_002607000000</Stop>\n                            <File_Name>/app/workdir/225/CS_OPER_AUX_IPFDBB_20100701T000000_99999999T999999_0003.EEF</File_Name>\n                        </Time_Interval>\n                    </List_of_Time_Intervals>\n                </Input>\n            </List_of_Inputs>\n            <List_of_Outputs count=\"2\">\n                <Output mandatory=\"true\">\n                    <File_Type>SIR_LRM_2_</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <File_Name>/app/workdir/225/</File_Name>\n                </Output>\n                <Output mandatory=\"false\">\n                    <File_Type>SIR_LRMI2_</File_Type>\n                    <File_Name_Type>Physical</File_Name_Type>\n                    <File_Name>/app/workdir/225/</File_Name>\n                </Output>\n            </List_of_Outputs>\n            <Breakpoint xsi:type=\"standardJobOrderBreakpoint\">\n                <List_of_Brk_Files count=\"0\"/>\n                <Enable>OFF</Enable>\n            </Breakpoint>\n        </Ipf_Proc>\n    </List_of_Ipf_Procs>\n    <Processor_Conf>\n        <File_Name>/usr/local/ipf2VO2.2/processors/config_files/CS_OPER_PCONF_IPF2_20150427T000000_99999999T999999_0010.XML</File_Name>\n    </Processor_Conf>\n</Ipf_Job_Order>\n"}],"outputs":[{"family":"GPOS","regexp":"/app/workdir/225/^.*SIR_LRM_2_.*$","oqcCheck":false},{"family":"GPOS","regexp":"/app/workdir/225/^.*SIR_LRMI2_.*$","oqcCheck":false}],"pools":[{"tasks":[{"binaryPath":"/usr/local/ipf2VO2.2/processors/bin/IPF2_LRM_01_16"}]},{"tasks":[{"binaryPath":"/usr/local/ipf2VO2.2/processors/bin/IPF2_POSTPRO_03_00"}]}],"preparationJob":{"uid":"1ff61682-5d38-48a0-ae09-1133ac451c9a","creationDate":"2024-11-13T08:48:41.390Z","rsChainVersion":"","missionId":"","satelliteId":"","keyObjectStorage":"CS_OFFL_SIR_LRM_1B_20240116T001507_20240116T002607_E001","storagePath":"NOT_DEFINED","productFamily":"GPOS","podName":"cs2-l2lrm-preparation-worker","allowedActions":["RESTART"],"retryCounter":0,"additionalFields":{},"metadata":{},"demandType":"NOMINAL","debug":false,"timeliness":"","executedWorkflowId":null,"catalogEvent":{"uid":"3df24b3b-a7d9-4a38-90e8-d052c5cc8458","creationDate":"2024-11-12T17:39:54.365Z","rsChainVersion":"1.14.0-rc2","missionId":"CRYOSAT","satelliteId":"CRYOSAT","keyObjectStorage":"CS_OFFL_SIR_LRM_1B_20240116T001507_20240116T002607_E001","storagePath":"NOT_DEFINED","productFamily":"GPOS","podName":"gpos-metadata-3-metadata-extraction-gpos-v7-7fbf94556-8kl9b","allowedActions":["RESUBMIT"],"retryCounter":0,"additionalFields":{"t0PdgsDate":"2024-09-24T09:50:27.000000Z","productSizeByte":4270525},"metadata":{"productFamily":"GPOS","creationTime":"2024-11-12T17:35:09.000000Z","insertionTime":"2024-11-12T17:39:53.920959Z","polarisation":null,"resolution":null,"productName":"CS_OFFL_SIR_LRM_1B_20240116T001507_20240116T002607_E001","dataTakeId":null,"validityStopTime":"2024-01-16T00:26:07.000000Z","productVersion":"0001","platformShortName":"CryoSat","startTime":"2024-01-16T00:15:07.000000Z","stopTime":"2024-01-16T00:26:07.000000Z","productType":"SIR_LRM_1B","stac_version":"1.0.0","processorSoftware":"SIR1LRM","productClass":"OFFL","missionId":"CRYOSAT","swathtype":null,"satelliteId":"CRYOSAT","processorVersion":"7.2","t0PdgsDate":"2024-09-24T09:50:27.000000Z","url":"CS_OFFL_SIR_LRM_1B_20240116T001507_20240116T002607_E001","oqcFlag":"NOT_CHECKED","validityStartTime":"2024-01-16T00:15:07.000000Z","geometry":{"coordinates":[[-55.008193,5.364364999999999],[-59.624466999999996,45.429336]],"type":"LineString"},"processMode":"NOMINAL","facility":"PDS"},"demandType":"NOMINAL","debug":false,"timeliness":"","executedWorkflowId":319},"taskTableName":"TaskTable_IPF2LRM-R-1.0.xml","startTime":"2024-01-16T00:15:07.000000Z","stopTime":"2024-01-16T00:26:07.000000Z","processingMode":"NOT_DEFINED","triggerProducts":["AUX_GEOID_","INT_LRM_2_","AUX_MSSURF","AUX_ORBDOR","AUX_SLPMSL","INT_LRMI2_","MPL_ORBPRE","AUX_IPFDBB","AUX_ODLE__","AUX_IPFDBA","SIR_LRM_1B","AUX_WNDCHE","AUX_LS_MAP","AUX_SSBIAS","MPL_ORBREF"],"level":"GPOS"},"timedOut":false}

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
        # Outputs of type Directory is not yet supported.
        - ipf_workdir
    ipf_lrm:
      run: "#IPF2_LRM"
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
        - ipf_workdir
    ipf_pp:
      run: "#IPF2_PP"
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
          source: ipf_lrm/ipf_workdir
      out:
        - ipf_workdir
    upload:
      run: "#Upload"
      in:
        ipf_execution_job:
          source: generate_job_order/patched_preparation_event
        ipf_workdir:
          source: ipf_pp/ipf_workdir
      out:
        - catalog_jobs

  outputs:
    job_order:
      type: File
      outputSource: generate_job_order/job_order
    patched_preparation_event:
      type: File
      outputSource: generate_job_order/patched_preparation_event
    # The upload step is not expected to update the ipf workdir
    ipf_workdir:
      type: Directory
      outputSource: ipf_pp/ipf_workdir
    catalog_jobs:
      type: File
      outputSource: upload/catalog_jobs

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
  inputs:
    preparation_event:
      label: "Input preparation event"
      doc: Processing chain input event
      type: string?
      default: "Some default value"
      inputBinding:
        position: 1
  outputs:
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
    ipf_workdir:
      type: Directory
      outputBinding:
        glob: "ipf-workdir"

- class: CommandLineTool
  id: IPF2_LRM
  s:softwareVersion: 0.0.1
  baseCommand: /usr/local/ipf2VO2.2/processors/bin/IPF2_LRM_01_16
  requirements:
    InitialWorkDirRequirement:
      listing:
        - entryname: "Geophysical_Constants_5.0.xml"
          entry: $(inputs.geophysical_constants)
        - entry: $(inputs.ipf_workdir)
          writable: true
    InlineJavascriptRequirement: {}
    DockerRequirement:
      dockerPull: 643vlk6z.gra7.container-registry.ovh.net/space_applications/gpos/ipf2:latest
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
    ipf_workdir:
      type: Directory
      outputBinding:
        glob: "ipf-workdir"

- class: CommandLineTool
  id: IPF2_PP
  label: Cryosat IPF 2 LRM post processor
  doc: |
    This process runs the Cryosat IPF 2 LRM post processor.
    The post processor is executed by a wrapper script that is in
    charge of initializing the environment as expected by the processor.
    Indeed, the processor expects to be run from the IPF working directory.
    The different steps of the processor expect to find the input/output
    files directly in the working environment. The paths specified in the
    job order does not seem to be used to access the files.
    Thus, the process first goes into the IPF working directory,
    then it patches the realtive paths of the job order to reflect the
    change and then it executes the post processor.
  s:softwareVersion: 0.0.1
  # baseCommand: /usr/local/ipf2VO2.2/processors/bin/IPF2_POSTPRO_03_00
  # baseCommand: /bin/sleep
  # arguments: ["15m"]
  baseCommand: /bin/bash
  arguments:
    - "ipf-workdir/patch-job-order-and-launch-ipf-in-workdir.bash"
  requirements:
    InitialWorkDirRequirement:
      listing:
        - entryname: "Geophysical_Constants_5.0.xml"
          entry: $(inputs.geophysical_constants)
        - entry: $(inputs.ipf_workdir)
          writable: true
        - entryname: "ipf-workdir/JobOrder-ipf2lrm.xml"
          entry: $(inputs.job_order)
        - entryname: "ipf-workdir/patch-job-order-and-launch-ipf-in-workdir.bash"
          entry: $(inputs.wrapper_script)
    InlineJavascriptRequirement: {}
    DockerRequirement:
      dockerPull: 643vlk6z.gra7.container-registry.ovh.net/space_applications/gpos/ipf2:latest
  inputs:
    job_order:
      label: "Input job order"
      doc: "Input job order"
      type: File
      #inputBinding:
      #  position: 1
    # Omit the binding to not include the working directory to the command line
    ipf_workdir:
      type: Directory
    # Omit the binding to not include the working directory to the command line
    geophysical_constants:
      label: "Geophysical constants"
      doc: "Geophysical constants"
      type: string?
      default: "Geophysical constants"
    wrapper_script:
      type: string
      label: "Wrapper script"
      doc: |
        A wrapper script for the IPF 2 LRM post processor
        that allows patching the job order and move into the
        IPF working directory before running the IPF 2 LRM
        post processor.
        Indeed, the post processor expects to be run from the
        directory where the output files are created.
        If not, it will fail.
        It does not seem to take into account the paths of the
        outputs specified in the job order.
      default: |
        #!/bin/bash
        PWD=`pwd`
        echo "Wrapper script started in: ${PWD}"
        cd ipf-workdir
        PWD=`pwd`
        echo "Moved into IPF working directory: ${PWD}"
        echo "Patching job order ..."

        JOB_ORDER_INIT="JobOrder-ipf2lrm.xml"
        JOB_ORDER_INIT_WORKDIR="ipf-workdir"
        IPF_JOB_ORDER="JobOrder-ipf2lrm-pp.xml"
        IPF_WORK_DIR="."

        echo "Updating work dir paths in job order: ${JOB_ORDER_INIT_WORKDIR} -> ${IPF_WORK_DIR}"
        sed s+"${JOB_ORDER_INIT_WORKDIR}"+"${IPF_WORK_DIR}"+g ${JOB_ORDER_INIT} | \
          sed s+"<Geophysical_Constants>./"+"<Geophysical_Constants>../"+ > ${IPF_JOB_ORDER}

        /usr/local/ipf2VO2.2/processors/bin/IPF2_POSTPRO_03_00 ${IPF_JOB_ORDER}

  outputs:
    ipf_workdir:
      type: Directory
      outputBinding:
        glob: "ipf-workdir"

- class: CommandLineTool
  id: Upload
  s:softwareVersion: 0.0.1
  baseCommand: /app/start.sh
  requirements:
    InlineJavascriptRequirement: {}
    DockerRequirement:
      dockerPull: 643vlk6z.gra7.container-registry.ovh.net/space_applications/gpos/uploader:latest
    InitialWorkDirRequirement:
      listing:
        - entry: $(inputs.ipf_workdir)
          writable: true
  inputs:
    ipf_execution_job:
      label: "Patched IPF execution job"
      doc: "Processing chain input event (patched)"
      type: File
      inputBinding:
        position: 1
    # Omit the binding to not include the working directory to the command line
    ipf_workdir:
      type: Directory
  outputs:
    catalog_jobs:
      type: File
      outputBinding:
        glob: "catalog-jobs.json"

$namespaces:
  s: https://schema.org/
$schemas:
  - https://schema.org/version/latest/schemaorg-current-https.rdf
  - https://schema.org/version/latest/schemaorg-current-http.rdf

