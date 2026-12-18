Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797611917;
	b=EQtCi27BR47iMjq4ki1D5HYVREH4oiR0AYFoOOA/drm8PAJ01vWZpY8p9sNy1i/5xRg8
	 3YTooK6xHXenxCFCiGrATLcZos0vjF1LxPZ7x9We311huwV9o2ttLi4rY2BtFf1o7oUHk
	 cgj1+v/6Qu+KFBdBBKg8HzwzlrIT3iPeUvR9SM9vNTvCQ3rJ/83HwE1lnW3ZK0zcLvLZs
	 FD1dBIurT26RmeHSpqJNQm7EcG3ZkKysDXE2Wg15DuSFA/M9QWfArS7kDHonGgFIMXmFk
	 +Q7+EMcUJNBgCqTcQ9I/BM4nXPpLbIOH+KW8lC/ew9JHXAX7XGlX0R+oWvRa4I49wjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611917;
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
	bh=VnxF04bQD8GzJ29SDIJuJ4qv0Ut9y+N1ncnibFXriSg=;
	b=wlRMG3o9Igsd03nxdD8tzwjvIkY8zODL6uOTlctV4ichP4nua3PStU0A2nYwZqCBBEDU
	 c0EF09LMckFidz5gl2lvNLDjFtqcJ5UPas1NFcC17UulvZ+fq1gx0J+7Jx/tAlTkTiqdo
	 rD9PMpnSZDIjJh3eIZ98cqWh0k10yMojEV0Q10JIYDFDDKB+kFE2BLdAtTPMAydct3P6+
	 Nn5Qu88Oqjed0vys4D8ratWJhaK3V7GzM1PVTnU3ihZL25vgsfv7b1LluQFMuNnEXuNzd
	 7upYzmK3CDfPtNGxos5xYSDwGmWTVsCMWGS//XPR4H8wWa3gKd6b3Fopd+eGHFgsByg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=GbW01Ozq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.124
Received: from YT3PR01CU008.outbound.protection.outlook.com (mail-canadacentralazon11020124.outbound.protection.outlook.com [52.101.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FFE606A32D;
	Fri, 18 Dec 2026 16:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01FFE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=GbW01Ozq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ahq9/IursklGW+gUHBb7RyOJfbWWceE6d37CZRPMCGbowVV3Q0E0eQnIhDyfmiklHjaVgoT2dnI1gjIPqzujPHracggaCfCTC8wZKDoPA3XbO3hXpMRyjAS4qsszVN5qeQ+ep4Z5LtZlxz+Cs7lmT4bCc7q3t8L2ijbR3HgvpljOwEx/qpNLSXNd6KsO4B/QjxlwUzHTFY3r/biWpW65NQ1J6D7ji8cc5JxhJjCZFWQ2brcQjFV/zu64exW5zXTPpOYdWDADcxp1oCDdQc9DFkAYUdOx3LgVyya4bE3iz5NHOeWs+WX+j7xvGNUHGf5NytS+mfwa82fECTm7dW+f/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VnxF04bQD8GzJ29SDIJuJ4qv0Ut9y+N1ncnibFXriSg=;
 b=IGppEtVkOE5dI7wdZ6Ec2y8xSoBgGSItRJO0dyfS1rYAsUn614VdBsCFyUA1iIVRHmkEi1GIAj7pRyDtfcDrlQh7TtoNENDb1J4cJ3dFyIS/ac27L/dmz11RqQYB3rmzITvR7KPDJ1o7E0BVE45Skx25ifgkbLGgIHHvhZhIwR4BWz2RIQX3ozW+gee6FbE+wnpG+nTtIFP8sf3V9P8AUWVFiODnX9VnWO71KodXhG2D0xvyS8oOroRqHHFqFYun8p+8zHtz3iD9XviDEI5L6k2OGufsNF+bqa1BR6A0Z1H9ThGNSIU+1S7hwFxl2XwXt66oLYh/S99yyad5NQbFHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VnxF04bQD8GzJ29SDIJuJ4qv0Ut9y+N1ncnibFXriSg=;
 b=GbW01OzqOxUPIxpxVDjKXMXYW9X45eVQvACjAxOShlueQGRii7gB2sGCc3scYDqvmY8HKNZaHTlgibXg/Wa9c8nfpA+AenBGr+QUk6MYpvZ6RA8RiIBiJB6LfEOg9gdpEDHO8FB5ovmIt23hrVFzShbrMt5Qz/x3OQRBzEZY2GtP9hPgDNA7j+58wW15bD96MpPscfs0y0Z6agilEohodFSG7Ah3y20QZTyHBYPjRTc6/ksS7eyqyLtGMTGuID9G7fOfxO2XpxnYA5Ey+KPQQ3aRAt8Rm1gJedBCQGCK0QrZfc/LDh/K6rCAGDpjfmuCZipkB5GCHAvifgMsSOJtuQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT1PR01MB8603.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:c6::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 16:38:27 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 16:38:27 +0000
Message-ID: <dfdf8f6a-4f8d-4285-8315-01b5c4a3c7e9@efficios.com>
Date: Fri, 18 Dec 2026 11:38:25 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 00/17] sched/deadline: second bandwidth accounting
 fixes and selftests (Xmas edition)
To: juri.lelli@redhat.com, peterz@infradead.org, mingo@redhat.com,
 vincent.guittot@linaro.org
Cc: tglx@kernel.org, anna-maria@linutronix.de, frederic@kernel.org,
 will@kernel.org, boqun@kernel.org, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, luca.abeni@santannapisa.it,
 tommaso.cucinotta@gmail.com, mathieu.poirier@linaro.org, longman@redhat.com,
 ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 shuah@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org,
 parri.andrea@gmail.com, m.szyprowski@samsung.com, kayracizmeci@gmail.com,
 weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
 cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org,
 keisuke.nishimura@inria.fr
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <cover.1797608828.git.mathieu.desnoyers@efficios.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQBPR0101CA0149.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:e::22) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT1PR01MB8603:EE_
X-MS-Office365-Filtering-Correlation-Id: a5e2bd23-8f53-41a2-3bbe-08df5d255780
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|56012099006|22082099003|18002099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	XD3u8uZjlFc0nOqtTbWhqA3Er6vwveK5dzrElQi/pcrcgbOcnKV8diWMGDqL9/cPXtgwzDTUfCmRxEGVnLQD4uRtudB+kPX8YaCoRmNESs2Swfg8Hxin1Abu7/CAqWIJMG16NrfHW2e1I2e+N6TH4q97slJTNehkzchw+6fNVeDqfIzfoqjALEclCVqpcXBwqakijJdfrqfcnyoACFZo4jHzp35fnqEY836t/iOq3OtE3dJE1YnGWBp6I6EuBkOIfH8tj0ByocxIz7MDUdOcAWxSmxQGENyq3D/UyyFW4jMfDVj6Lj+jNr6l88D1uc/vsC8BGKWDGCxneBoiN2HNmpkHynlnYe2KXSj2KIuQK7/0cY9TPMVpeSM2YRIsCQDUX1MiPlgIcDVlzwJeog9h46ziAirBYoncZk9PRWNpuh68ByxFf2WBqlQuyST9vTHDjldgfXPLAw216O3qajJFe4FMvsQat3dsFJPzZs7dupPgfM/ezdAEwfp1a2SMdnC1XxQ1K8F4fMOC6yvOeVfARLgjZV2/jHrHQD/OUdvFWuJUMGGNGWvsh5FSYqE8D4CI8IyaJBYobmE3oAb1chS+K61gpJcxoznSvm2V6Xs8Lcw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(56012099006)(22082099003)(18002099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Rm9CYW5CV0Q4akEwclVRTlNaZ21zVzVIa09zZTBUVkROcTVKbDBNQ1JnWFhy?=
 =?utf-8?B?b3phS1l0SjhBY0EvaHVLWXhFN1lubEF2eW9VRFNnMHZja3ZnMEVYUzNESkdB?=
 =?utf-8?B?ZnJLdXlSSmVoRWpMalJUb1RxYjhwK1JOa1RlV2RJeHViRFhuS0k1UTRZVHRZ?=
 =?utf-8?B?MldZNFloVXRKZlpoUmh3YmxjNGdvNlFNSVR6cVExby9YSGF6VjY5RE03bmRG?=
 =?utf-8?B?WFlqUUxpTW9oQzAxZllSZ2tTam40ZjJXWEJGd3V6WmdPV2lzUmUycnQ4ZkNk?=
 =?utf-8?B?NDRFekpUdWFLc08rRUxtZXRaZkh5UHJvUXhMZXhXSFJuRjJJc2t1QkhqR0ZB?=
 =?utf-8?B?RnpraEVNbTJXNjVaZFFibUczSk5MeUZlSVhrMDhkMkFOUk5oSldDcS8zdTNM?=
 =?utf-8?B?c2cyeTN2bFMzRlFUZ2dTYURhSjdXZ0J6R0dVTTFlOTVjRmEvbE14M1dReHhw?=
 =?utf-8?B?bGF0MDB1MjJFdGtPK2FheWR1cXlOeDNEaXZ5MTUrL2ZDREJLeG8vK1pwZ3BP?=
 =?utf-8?B?ZUliTlkwZEpuSGZUOGNNODVtVWd3d3YxNnRVMFRpWmJVRlRidCtlS1lrSmNC?=
 =?utf-8?B?bDA2VnNBRXZtWGp4VEFYeDF6dGZSSnkzZnNleHArT0FvN3J3NFJMbWszbXlI?=
 =?utf-8?B?YldzSTZJTmZnZFNRNjBpTmdnL0tIcDJRRDR5YjZIb3EwK3FCclFKTUVPaStT?=
 =?utf-8?B?eVpubjNVWlBoMkRJM2N4SWp3bjduR2ZyMzJ6bis3T0xOZUROL0lsM05YcGd1?=
 =?utf-8?B?SFF4eGF1MGIxRFM2MVJ3cDVOM1RTeHQ5UGV5SkhpUVkvdnhqbU5Ld09pTERk?=
 =?utf-8?B?STBvRk1JNUZpMDlvODk1NnBUT2NVekZaSTFsSitBTHU4MHVGU1VsTENjZFBI?=
 =?utf-8?B?UzhVekEySzV3K2F6dmI2aW1ZVWFFeXlkNzlDVHk1NktJM1BzUHBuNjdmT3dR?=
 =?utf-8?B?Nm05NGczZXhsODN3NnpkYXZwMG85c3g0em9tVWROcXJFUmt6YzJjcHVmWjFm?=
 =?utf-8?B?M3FTR3ZNS0RNUlE1ZGNEaGhkRE1hWitLay82YmsxMWl5c2pleWRmU0oyUUFU?=
 =?utf-8?B?VWVYUkZDekludUtsUmdlbm9MU2x5RjRMSUtzUmRBUjZ0d0Vna3FRTDM2YTVl?=
 =?utf-8?B?a0tsQWpCWW90REgxc0pSc0laT0NQdW9QT3k1aFV2OVRabU9rYit4aTVkaS9v?=
 =?utf-8?B?UkFpam5EZmJvM1pQc2kvMDMwU0hoQ0hUbkZQd0o3elRJTXQ3QS9KWDRjaUZh?=
 =?utf-8?B?NlBrWGhJdVZrYVprMmp4T1VoWU40SVhXbXZRNG8wdVpiSHBFMlE1RkNIYzVO?=
 =?utf-8?B?QkhzVDdnc1NMTDI4M1RZMzZsLzBrWHhXMlYyanNaQnVuajFDdFU1YmhNZWlW?=
 =?utf-8?B?aE5hN0ZlNVFlS1dlWWZJdk50SlBIMlFSTm9QK3kxbmFDU281bUFaK3VyTEJF?=
 =?utf-8?B?OTZ1YzBLMXF4SlkxSmlodGJKaWRSbk5BS095ZUpuUTh1OUM2ZjNMNlE0RmRM?=
 =?utf-8?B?ZGxUbnVvaFd6QTRKblpZNi8rd3gzcXhybE5aZ0ZTbUtXVEhVbXRFVHpwV01W?=
 =?utf-8?B?OWI1MDRldUhqQ3hUMXR4S1RhYmJPTVZNSUphYXVNSVUyZ1FhbEg2ZVJZVm1E?=
 =?utf-8?B?NlRkYVlMOGxGdkFnUEJKMDlGZjk5MVJCRGZGWDRhbzNuZXpaWWs2VkNrZkNP?=
 =?utf-8?B?Yzkzc1p0a2owK1JPVlI0Wk1PMzc5ejB3QlZ2YmhFNjZWSnNqUnBEbjhHdnZB?=
 =?utf-8?B?QVVaRTBJdDh6b0JrcHRIWEZESmJMVW52TGRnelFkaDBLS3ZhM1FNTDRzQzhY?=
 =?utf-8?B?b2IxYWpLN2o1STZldExKRS9ZdURwdGRZcnYrQy9XdUovUWhWZlRBYVhaaVB0?=
 =?utf-8?B?VitwNlI1Q0NyOWRDMU1zRGR2cERTdHgzVmgvZi9LK0hwNkN5TS9TL2sxaTRV?=
 =?utf-8?B?bHBOSUUvMDBDbEJ1eUJINWhzZWo3eEl3SVBEdW1TUEdtUFJnWTE2OHdUa1lx?=
 =?utf-8?B?VEYzR04raDZNRlFPc0Y3dEp2TW9mY2NGSVJ0dmJnbjFKcTNva1VNcEpVSWVu?=
 =?utf-8?B?VmZXUEJDODVWQU5sa3I3VExYekEyNTZZdFAzZGQxVFFmQklIQUg0WXBGYzVB?=
 =?utf-8?B?TkJoV25keVB4ejBqb3ZVNHpST1A5dTVnYms5a3BEK01kM0FNMjZSN1BQYmJ2?=
 =?utf-8?B?eG9qamg5aE1hM01SSXlUWVRpV0ZHUGZYdHN4RHJqMTNGZDdDYkN2M01LcUp5?=
 =?utf-8?B?Q3c2elFCMHZYK2YrVWVrQWFoTndtRkhaNFhhVndkdU1SMzREMW9GM3pYVEd6?=
 =?utf-8?B?WVlhdUZaRjMzR05yN0RacHBURTU1UjVhRlo4MVdFZ2ZXdkpYRlA0SmswMVpG?=
 =?utf-8?Q?8QkE9ZFbhLz6hhDU=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a5e2bd23-8f53-41a2-3bbe-08df5d255780
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:38:27.4024
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zRymAMZLbbVIl+dYda5mEhw6/0bEDMdqOSQSwJKM5IpVnZiIJtYw8e5h+XzKlbAW7DlXmKCcomKKFvBkcyqnUrOMKptpC4yAzVHbnp6fNQw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT1PR01MB8603

On 2026-12-18 10:48, Mathieu Desnoyers wrote:
> Hi Ingo, Juri, Peter,
> 
Sashiko _still_ found relevant issues in this series, some
of those are in Juri's patch. Please don't merge this series
yet. It will need one more round.

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
