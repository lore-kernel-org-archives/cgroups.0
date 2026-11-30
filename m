Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.115
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052483;
	b=QerrwtjdpXHESsskJojtOKf8ieisQkTEuBHh9KHeNjdgzF5UpRMiQMf1x+oIvRazjJX2
	 CAc2Uym/4Fn/lVIdyWYFK4sDDMMmAFMMOCaif+a6PuCF37OkbnzpD7EppaMokqeOiU7a4
	 /e3wYixb1uqjNbTAdfQ7bQsdWP0le6z3jKXAXynJmleuyJ5tDw0JzOKRqX8Q2V3iFF/ok
	 5dP1/s0yL3XO9rLMpEsEr8v3K178wPAeNXKPVAIi8suPUvaiPqZ1NZh7VEi9VwWwHcMfh
	 FRDx2kpEspSFh7k6TalT0lX4WvvsHD6dibELg4/imXIBUtPRSsIBOrJRLNmqEGArOrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052483;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=SeD0O2/DffWmj9i/TGkm7XiOI1Y+6iFu1EjI59Pbz98=;
	b=IN3c6eV43ghp5pgbZ4wUe1yvALDfI2ZbkC5kToBBZLhPBpZNkmK06wJnFiUZCqtNWt6q
	 3xVypRrWJzU2aBbMbvn6YwFVpcJMcABanr+LH7mIDnZXk0OE+j/0NGDOtKQkYDee/uaOO
	 0dpN+Pw75Ul7tig/QdLr0BX6FRBFpsWSQpMevjDGQAikENdFm8unHbc0zRrqEN3CAJFCW
	 j1KDEkwGxVWCDi8FGd4w6NnR/lxhDJUDHjKT9QgYm1exp/JRG2TFTGxpnTzMEXUXI39l+
	 ydJt4OkxtYLmlrABAumX2nzL31OJTaoxuaGXooV4cH768nWSM2S8Mdae3XVk/H9lkmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=iOGTmR9I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.115
Received: from YQZPR01CU011.outbound.protection.outlook.com (mail-canadaeastazon11020115.outbound.protection.outlook.com [52.101.191.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0194606A31C;
	Mon, 30 Nov 2026 15:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0194606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=iOGTmR9I
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vj8qWUCS6eMtZdMQjPaVZhRMLnqKpUTS12xi9aBDNr75rmN7kXOphONBo7sX3xOyM9W8luk/tinrKiHhvnbCalbiXiU35Gl2JQbUOYUNP3TvBCrOmGjgavSfXVozdopjrX/4g0Iy/ZAviCa3Pu2QoXINQKfwssmVrwwgkrBgAlcvMSga7IZFKYKBShsGMWD9JwC0gacakZ9X/EVhVKwz5Q4n3OcZwSx3ux/T60IX4YChLLVpKfRC9v6HbCRM0fa2QlGsL6kfzoXMl5t2onF2M1+5mn8qvcseFdudBJF3p50o7poN0hZ0c4iHXG+OH3vnvR8EeM4gaxVQITSvYBlxyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SeD0O2/DffWmj9i/TGkm7XiOI1Y+6iFu1EjI59Pbz98=;
 b=MnHVwilk2sm4gp8cHER0q4VxpSV/2ao3m6yI04paTEuHBJJg2iuaXZfVT78PbGLB2R7w3mL7MUtMG2Lx6wKi2WmYgUo183neB6N0LmR6xtrQ3vbzNuSt6lhNOyyqCS41MiD8poEPXn2UZDvARPLxUK5lNn12tthwzcQQzj+ZNsdlZZyANkpuImFWHObm/h+MFzYvdFAWKfHRVqm/lxnIlk5OPuQz2rnTdD43f9tfA4tbVM0hgm1vaotJbD4u78sEfZG6FEc6Hcq1lBimmU0QkBK2CCMW+aliS3kH76BObTVr/Y+s07lyF2f5457/yTfidyxuy5C5WokOJ5Y8CK+uyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SeD0O2/DffWmj9i/TGkm7XiOI1Y+6iFu1EjI59Pbz98=;
 b=iOGTmR9I5m4KDb3H0BPLUn8V8OE4gHqGPswHQELAt9ZuVPwN9kbcWfVWy+Gf7fMTfFJk66D/xQdUdhVSYJMas/6Cpl7JYdPyy7eJ8WBAaw8gOnWy/RWkyI/lVhmgfUt6W9IK2LP2CVQtuHT+mT8h+kiERkRkpfFHw8S3vZ3uCCDlmlpp4awZD086+fCcQ7qGXNAK4roGeMnxPyhpVA1hIQlo5yikaj5fUm/PFJeZOOKu1fqgDaeNNLLzmhAlJRgiLCUwvqZ3OrcUksXUH0RMRamCy5+ZqoN8mqIaCaZnFfh+OolduuRs5O29AdWH1IvwmT2xi0Xf/ds+WNSuxQKnRg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT4PR01MB9751.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:e7::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 15:27:58 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 15:27:58 +0000
Message-ID: <a7dfc111-d114-42f7-98be-4d1489cc6a21@efficios.com>
Date: Mon, 30 Nov 2026 10:27:57 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 27/43] sched/deadline: Replenish a throttled task
 boosted while asleep
To: Juri Lelli <juri.lelli@redhat.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
 tglx@kernel.org, will@kernel.org, boqun@kernel.org,
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
 luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
 mathieu.poirier@linaro.org, longman@redhat.com, ridong.chen@linux.dev,
 tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, shuah@kernel.org,
 bigeasy@linutronix.de, clrkwllms@kernel.org, parri.andrea@gmail.com,
 m.szyprowski@samsung.com, kayracizmeci@gmail.com, weihengqiuu@gmail.com,
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 stable@vger.kernel.org
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
 <20a888f86e1cf2d286e5848b10e419c0a5e2a3af.1795771148.git.mathieu.desnoyers@efficios.com>
 <aw2MywDTn3-4OkuK@jlelli-thinkpadt14gen4.remote.csb>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <aw2MywDTn3-4OkuK@jlelli-thinkpadt14gen4.remote.csb>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQBPR0101CA0338.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:6b::6) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT4PR01MB9751:EE_
X-MS-Office365-Filtering-Correlation-Id: f4af1ed4-aaf1-4661-89f8-08df4ef683a7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	5Bw6s3ElURsNiQBj7ASxjXaOeJHM3y9DiyvQfr1xXRBrcnb3F7sLxhxaoUguEQmlUZLjCzFO/otEPWI73lchRAn0+CrGp7W/zfSdbADhewDZZAzZ/+kXxYoccVnulOxks3VBiG29nWH5IZlnEtFVN4twAa9jSj8UdTQxUGTFYmwC84PY8QckjEbRpZXshdwujFuX+q108/Bw1CykaKCCAHWq+NH11+yloHSDRKVoi1sqlsdCmstqdPZfvBof05gwTEfqkdVP9q42PDsJK9PX5wSgJh7t3rcnvqWt3eqZ/r4UJvnQZbLjnqH4MoR+ZRVY6ITlf97yalHmT7Oi31JJJdk3stQhdw8l0V4p56cENl2frpxxDD0p3uwv/tmRy/zuI0+yFzyThJ2D27INmLUWbl1YN21ySasUZ2/oOLjRA/JNuniGE+rEDD83ofis5WAKEFw+pKr9JaHTWga73SCxL4ATCgZLSETo4+xydijkFpDoczhzG9Mpc5PkVEJY9oJBkTWM7S8hM8t+r3V9LxRVqN8xIEnpw4Lsk26EoyHhl8IolUrtPiAtRkTHcAJp6lLMJKu8iTuwkETNaGrTGjroi5Z0DQgrJRDZvVK8HnLhsGc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S3A4S1ZSc2lnVG16eWJGQ2RFWExYNjE3dmVUOWozckNaeTdlRzZkU1JvS21M?=
 =?utf-8?B?TWVQaTB5U1JjQXM0UEt0V2R2WHlQclJvb3YzZnA3cUlCK3RTam96aCtEUmFC?=
 =?utf-8?B?U0pBZWZaalRLaWp4eWE5MmNpaGZuWC92V2txRmlaWkZXSUtWNmJSU3ZpdDZF?=
 =?utf-8?B?bFd3U2JSWUg2MW4vVUdXY00yd1RwZ0k3M2QrZkdDU3lxUVJBU0lLRFFVbUVT?=
 =?utf-8?B?WG51KzZWeFFNcVBHdTZLM0FPRFVFLythTVNhdzljTGpQdzg0ZnY2Q2tSdTlw?=
 =?utf-8?B?MysyM2N0ZkJjVmZlUFZqN09nQUpKUTNpck1QQlZUNXNmYi9qUHNTWk9LNkc1?=
 =?utf-8?B?OERuUElEbUM2b29raGVJTm1lbkduT3M1NS9YcjN6UlYvNkVCdkNjcGVsSXRX?=
 =?utf-8?B?bEZPTUoyYzd6MGltWjJST0RxTGtJZ2tvM0J1NkMrZ0czcXZWdGlTN0xvY0pz?=
 =?utf-8?B?dzdFMWxETWl1VjRMMjF4Y21ESlZ5dWJ6RlVCQUdjaWNRd1lwbUp3TGMydjYr?=
 =?utf-8?B?bG9tZEUxN1BXWW5UZWZTTnF5YlpHY0lZRWMxSkw3ck5Vc3ZEZnJoN3orWWh3?=
 =?utf-8?B?bTVxZWtsS3FFWmZtVGs3aE1jQmhMSHpCZWk0cU5FM3hnWXZCeERRVWppL2Nv?=
 =?utf-8?B?Umh2WFdtZUFVdXJIY0crMTJMelpieUdFMjlEMmNDK0JnMkN6cEw5bkV3ZEdC?=
 =?utf-8?B?VngwV3FMVFlMZEc5end3azE2eUY3NkpMbWJNMjYvN2oyNE8zUlZWT1JxT3FT?=
 =?utf-8?B?U3JWTHJzQkR6dnBqZkJva1pnNWRrckJMSUZTa21xVEEzT01BYllBb3hiTmti?=
 =?utf-8?B?Q0RaY0diaHBSZFNTaHVHVmJDcXNkM29UTFVtblhpVTh0K1ZrMXNRT250Nzho?=
 =?utf-8?B?QWJPTzRSaUVEVWhQdTBhR2NObHp4YjdlT3JNT05TTDRGVzN1Y1N2UU9jZzE1?=
 =?utf-8?B?L3JscWlBenA3bnUyUTBIdlI1ZXRyazBhQzJFbUcrdWgwdzQvY0dOaVBRWGpn?=
 =?utf-8?B?MURhNlEwNEl3ZVFjZnNNY2dvd283ZCtQcEtxQlR1REhySHpzN3dhc0xQZXpH?=
 =?utf-8?B?UmV4WG1jelNZVDBMVUN5S2R6a0dnYlNtNnQ0MEtVNCtTNExhdlBYK3JnWE4v?=
 =?utf-8?B?bVBMaW1rODRHSThibEYwNy9pVmMvVWNSemk3V1hwREpJcUd4NDBrR25UeTJy?=
 =?utf-8?B?Y3VNcU9pb3lWeVAwSFFsaG9WME9FbFNkbmFNb2VtK0huRDZvMEMvN3NtQlJj?=
 =?utf-8?B?bkNmdy9sQ3ZnRnkwMDVMbnRUUm5tR0ZMYkVURVBkcG9BKy8xYTdSL29wQXJ3?=
 =?utf-8?B?YVIvOGY0VUhYT0tCUGp4Nkd0eGRNVmUyYkFmNUhreHVYRFpHNUMyaUhqOFBp?=
 =?utf-8?B?RmVxVzRhNVBXSkdyL1ROQ29ZcjhxNFh4SzN5ZDZHeHFuRVlnUEwramhMQk5m?=
 =?utf-8?B?VEJ1Wjcyc3VLS2I0dHVuaGJmZzNHVmk3bExzMm5TTjR2RW1jVStNUnhnSEYr?=
 =?utf-8?B?TmpqSm9JVEhWMDJ2dEcrUWNVd3BQcUhjTmVpMnE2c1phMWdtMGFVajJKdFFT?=
 =?utf-8?B?UXJVNnEvSXYwNUpNRjBKcFE4MTA0R3dqOWovSExPcE84SXFldUQ1WlFNSzl5?=
 =?utf-8?B?WW9GRWlJamlnK2tHaTRFOXNmU1NEMUYwWHVyWUpwZCtHK1ZFNnMxNjg4RXcy?=
 =?utf-8?B?Tm5KanVVaFdsV3ZiZ25na0FDNFdqcTR0QzN5dWxLT2pmd1BGek1kbGx2aito?=
 =?utf-8?B?cnVHT25wNUZxa1p5TDZhVGw2SHNzS0grV3JYa0NZcDdFVVNIZVFNVDVoUm1F?=
 =?utf-8?B?QkRRN3phOERDTHpQaFhjWmcwZktZY3o2VzJ3VTBPWDRid1lRU1JFZFh2UldG?=
 =?utf-8?B?cnB3N3NiRHo4amZzaU9SVVY3OFJjK09SZW9oWXlpdk9RdUtxNE1PR0l4RWVn?=
 =?utf-8?B?a0s3ZlQ4MUNYY3B6NThSZ0FZMmRSWVd5MlRkRlN4UjcyYjlxSjl5cmd3WUhB?=
 =?utf-8?B?MUpoQVVOamRCSGNYQkp2UDdEWEdST3NNUjhMNlhrZUpRVUpzYzJEZFlpcUds?=
 =?utf-8?B?NEtERDQrMVlwOXRHcmpqdFhGcjI4MXlUVG9PSW0yS2psUkRhVnVLWks1NzVZ?=
 =?utf-8?B?Z3RWSjZqL2M1WW9jMEZMOVNIOVdreHdzNHIzekgvdkd5S0dSa2doTFdJV1JI?=
 =?utf-8?B?c1Z6cm5ObURVaVRmc2I4VVNkRm83NGNodDJFaFNGNXhTTm03M2JUSlJHSWtF?=
 =?utf-8?B?V1NiUlZkSXo1WE45K0NiK0lieEc5WDhBRnp6UEY0UCs3UG1HaXF3VU96Q28y?=
 =?utf-8?B?eEtLNWs0a1AxejIrZFROOHNrN3VGT0VabUZQcnNpU1N1YjBwU2grN3BXVkNr?=
 =?utf-8?Q?RGUH/RqsToyCx8Cc=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f4af1ed4-aaf1-4661-89f8-08df4ef683a7
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:27:58.8476
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vQ+kK0ZTTgC+1MqeX5aSCIxmsd+MYzhROjzVnOazIFJy9xFbmU+GEBLRxtkKhmEnql/8JOwVAKYx8s1dfVnpKPJ1KSJQ6WEAUDSsptPRtU8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT4PR01MB9751

On 2026-11-30 09:48, Juri Lelli wrote:
> I think the second one should rather be "sched/deadline: Hold a
> reference on the deadline donor of a boosted task" (23/43)?

Yes. In the next version, the changelog cites 23 in place of the chain
walk patch. It also says that a stale donor only makes the refill less
accurate.

> So maybe 23 and this one can go together, ahead of the rest of the
> series? If it makes sense, could you please fix the changelog
> accordingly?

Yes. In the next version, 23 and this patch are patches 1 and 2. This
one needs only 23 and the first series. It carries your Reviewed-by.

Thanks for the review,

Mathieu


-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
