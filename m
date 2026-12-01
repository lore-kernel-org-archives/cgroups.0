Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796142482;
	b=LxPJ1CE9rQB9ehe3obQhcUwPWPmlKtDUKxVyxXhKuGSdEwTQQlWrD6qmGv/e3nQdxOCV
	 zbEFIqB58vJp23H89NG7cebpiqOPlTSbl1cWIY10g4LfxstOYv6kF3F5oAE7ycxapnCUm
	 G9Or0MyANpWNIPqPBkw4ZXpbQ94Zn9gR1FP+otAU3l1Nj/0EDBU73fXojRZ8nAmCtIBra
	 2REneLZAM3UeMpXsEPxqFhQheCRyt2ort+JZi/f5kKpRwaxRz4FFiSo/R61vejy1wBQn+
	 J4pycKIq1aOk05JMSnPVOz7HhbMxtfUSK2HQhTDlrbmeao1m0G3NyTb67H0PBDGjstQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142482;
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
	bh=USUXfhjYD06wiheiIKCxH+NP/4wuI6aDXDnM0MsKrzQ=;
	b=fYSXrujf9MfyPTiVLVh2s2Id6CYeSJQOCOkN09QeYUn1YClwGU74PB8K+VI3vDAdwt8m
	 TOhPUWTkGrXHGRxYD+4gxkHCWSyrdVtsEX9N91iSgLdf1c1YrumxfjCkubpmz2FuUyM5W
	 xvSCDvpJdcqFwDIn+0BgglLtL/gY5+yvY80odF6Pcv2RwKb0at4kVI8JSnDfLr1xk8L30
	 MuaqtaD3zuOKOfMq9YfaXjcMauGHQAlYyzegtZOsXDwLzKDdzRguhyYcMdT1YW5FGifBs
	 L+/GkownhhOEYJkmuWw1FVLVG0lRsXdT/7QgEdMNWl/eT4YsskK5F1HyMnmYr7L+bRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=guqVSFtu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.108
Received: from YQZPR01CU011.outbound.protection.outlook.com (mail-canadaeastazon11020108.outbound.protection.outlook.com [52.101.191.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 112D1606A33C;
	Tue,  1 Dec 2026 16:28:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 112D1606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=guqVSFtu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TycOgAAhNXRkJ0WTn2xIaSyDUk+Zk5jfFJ0RTYnI9r+lZd0OC6J8rNryEMfUHhFZSEq48yqcijl6GgH06Ma2VZ7SZi6MbU0mEoDlhvZueOi9areYwXbiNkJ+GuzaR21Bj4/MchVy8mop60KXDXh8zEUnEAXM/NbQpg5Dhu094cA1tE5N6oCXXy3orlBXXqduU/KMln990r9X7Aa0LV74r7GOlV3FEPhdE3kMsheVSQdTDu7FQinINIh9imPm2+LsnZbmOInLQDCr5xOYTBnH4PULlamCJ7XsE8zHLcgkZ0bzUEqiO2eALy7gWIa8dPp3mz3sxULTV+XAg2vwqcUeGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=USUXfhjYD06wiheiIKCxH+NP/4wuI6aDXDnM0MsKrzQ=;
 b=iNtHo0tcnJYhPh/X2NicnAulx9Jly69l36t6YMH9nTuH5dMPMWvV/ae9ggwhg6tDENNdtpwbl86BRSso6TuBDpSQzAMEU/91sHmyP0Jih6sq8/W9xImaZaCGIJd/LYIM/BtCkOrpgAYh6/nnWdv42wZ6auEwSqSxcW8V5Wx/tW0E2QeGgw8F03RcxDB5LsShtfy4moEIZ9Dqob8fQO8IsaGr8R77RNUiQHni70U5FOpanVKkQEh9HrMviP4h649xx7ZsVRdYUlgT8aa+RZ6REQQPZX0GNWTmLhIgzXha7shzbW8FIiaSZut26PDepcGE9kHyejgMkzbvlQiwtw8djw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=USUXfhjYD06wiheiIKCxH+NP/4wuI6aDXDnM0MsKrzQ=;
 b=guqVSFtu7OQ6u7KcDMYxmxdw+BePGSs1aIrx4wVQihdI0b6ghIOlgTNWYC5YzML7Au+23UCfUFS5inPA4lWNZMU6Kbb00SqppSDbPWPDf9hO2a43tCbLKSFXusWq0c9vGG4q2GnpeyEWG9P3DaGqtuumJcUdJ2D+weNQCwBe8ihtdn0kZ7fnRu3pmpHvSYKezJCxNy3aCfOP0eUmRjMo8FxF70c6VxIAS0pTMr0QoGTfoywIF7YExq6uk+NOJ1pIwk5Y8GdPebCG2u8wH5jcfQQ0PeendpxjONuNmb44h/cW+KBC1T8wKjrKevysdIrHENPGs8DwqTIAOqrMdp6rVg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by QB1PPF8A95578C7.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c08::25e) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:27:56 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 16:27:56 +0000
Message-ID: <3afce978-6ba3-4583-8a6c-181c0a8edf70@efficios.com>
Date: Tue, 1 Dec 2026 11:27:55 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 20/43] sched/deadline: Do not truncate a bandwidth to
 32 bits in __dl_add/sub()
To: David Laight <david.laight.linux@gmail.com>
Cc: juri.lelli@redhat.com, peterz@infradead.org, mingo@redhat.com,
 vincent.guittot@linaro.org, tglx@kernel.org, will@kernel.org,
 boqun@kernel.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, luca.abeni@santannapisa.it,
 tommaso.cucinotta@gmail.com, mathieu.poirier@linaro.org, longman@redhat.com,
 ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 shuah@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org,
 parri.andrea@gmail.com, m.szyprowski@samsung.com, kayracizmeci@gmail.com,
 weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
 cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, stable@vger.kernel.org
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
 <3300daac81b2483e451bca006dfaa2da5b21fced.1795771148.git.mathieu.desnoyers@efficios.com>
 <20261130141225.1e78e5f2@pumpkin>
 <777f6ac1-d7e2-43cf-b9c0-19cd5bebf8a6@efficios.com>
 <20261130181642.23d46e0a@pumpkin>
 <f05cca75-04e1-4b54-973d-fa4eb5e9dbaa@efficios.com>
 <20261201161454.61083505@pumpkin>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <20261201161454.61083505@pumpkin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0362.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:fd::17) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|QB1PPF8A95578C7:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a7a5c6a-f8ba-4a0b-0b7c-08df4fc80e33
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|6133799003|4143699003|18002099003|22082099003|56012099006|10067099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	AhC2xOdJe7ythxQibZRWyORcyjvd4WmB4NFRzp4SWhUMNMB1OezHIY12abwDop+sCLM+go7inLhH2LSBwqh60UAYa089Hdz4ZIsEdnO1ZFXQ1gFzzzImLFNMxTv4OqB/PesVG22x2nx0L1Zy07dMXcyQ4KOjemKBk6MWW9U9a4DW+Xw2bEIr9Gljw9e0wZ1sFt+IITF5exGiLERtIsfDeTwvuEqEgNWTfTrZJdeaYHsq7poDOwQdNqLUKlJ7AkHmFwylgxxO4Yic1m4MWGw5hnBF4skJ/Y6bvu13D2iKzj6cC71Ctfd3+50vgWgSgUNtcs8sPcmBnlul3CaOMlFBvaNlExMOEIF9w5fv4MPoMUS3Pvl6QvwJLD7cqlAiT6Y/M9EnZS+/lAbYJFyG7gFyUrBGCDNbF5/rKZ49zhjlMZsSSkMlz1qe7wKEetTk8dF9BABcWGB7a2/9Xjc1hle4gXyYq8kSWzHTk4+Ffpw/viO6laKR63ANYhRa8PGVrJrYFRvSJk8bhoXyeM/B3k1vspX/HkKU0IiW5rBEhTKwrm/wTU75BE0aKwopSd7Z1LKWwto7ub+hza4XCjnJV34ocpXbvKEgarDYVrQlydzC70I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(6133799003)(4143699003)(18002099003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V1J1NVVGejM1ZVRQdXFEaWYwcGRZYng0aE9zTVpUa1Q0WXo4ZnVvOGRXVjRP?=
 =?utf-8?B?cEFzVnhRK05qM1VBakNtS0JvK05nOW1tU0Z6KysySmpjblBBSEorMmVIWlcx?=
 =?utf-8?B?MnNnREE3M1RPRTZkZktLaFBRdDY4SjdWV2FKcTFOODdSOGlMcGdqTjh3Tk1G?=
 =?utf-8?B?a21MTWNHV1lCQmRtTHZPU3pab2dmZUhtWlhpYjVRRFEyMmxXbU9WZTc5aWZz?=
 =?utf-8?B?SmFEUERTUzRYMGpQclplTDBKMDN6RnpTWElqc1c0M2oycExObENlbExzbzl0?=
 =?utf-8?B?S0RPNlpIdXBzRkgrU2hBU042ZUlKbHplMGZMYzdxYkJxSXBXVElaUkdQOGRU?=
 =?utf-8?B?emFZVlhKN0RmTTA1cUxIODYvNTB1YndOUXhBSFRCV05yY3ltOFVBY3hWWExV?=
 =?utf-8?B?cm5EOHZvWlhYUjE1bmpVSzU2QUZaMkJ5UTh4bVlKM2tBMGc5eUNNcE92QXpq?=
 =?utf-8?B?cWpPZ3M5ZTRwYXZyNkp2TGRJZ25RMHZKVHNTNTZaVHhOVmUxUjg2UWtZdGZV?=
 =?utf-8?B?LzNFVXB2RjdsOU5lQ2RkUVpmM2Q0TlpMTlpqTDdUZFFDSkdxbUNiVGgzalFk?=
 =?utf-8?B?RDFmQUNEM1dEL1ZWVUJEZXZJWWRFb250TC9sOXJWT3VOMHdDQlBnRVBZN0gy?=
 =?utf-8?B?UjAzb1A4ZVJkd3Y4dm5rekprK09FSGdmUGxnUHhFMEpUdXFmck95d3J3S2Zq?=
 =?utf-8?B?RFYvTHE3MzQzc3lTa3JRNDV2cUZTQ3lSaGduM0Y2M2xzR2VOVTRyYXNIWEMr?=
 =?utf-8?B?WURmTzYzSTlvNnR0c3hKcXNYRGJuZ3NMaitneVMyRkNWbVBuYXo1NkpIUlJU?=
 =?utf-8?B?NnRzeS9nWnpSdHdpNXBSYU81RWREa3Rqd1g1cUkrUzBmcVV5M1JKWG9rN1A1?=
 =?utf-8?B?Rk9tcE54L0U5Z1BPemdMdjdTM09DNk01MkhuWXNBVlhjT3VhQ0F2UTdJaG0y?=
 =?utf-8?B?d0ZCUTkrWmZjdVJYc1p1UExXSXp2WVluQUJBZVpoVHZsWkhhYVVXYlhCQ0NM?=
 =?utf-8?B?NG9TVm1pOTlTVDhjSGw2S3M3V0N0dHFIazFjbUJrTWhTalhUM0FERHd1U3Nh?=
 =?utf-8?B?cE96cGloMG90NlJ4K3F2ZHBTUldGTktQbFhVQ0RiS0hjUUVtUy9Va3pDdjBW?=
 =?utf-8?B?amsrL0lON1ZFUHo2TENOMXNUSUZUcHFKYWFvR1Y4dkhCa1M5ZUxMUHBmTXhE?=
 =?utf-8?B?VVJ1YTNycmZ1MEg1UytxVnh1RzQzNEh5WlFoVGFrOWdDQ05pVzFqcGt1V3FD?=
 =?utf-8?B?NWpLZ0NGL0pUTVN2TG9hNi9xWGplSk1DS3ZjSE5TWlMzRFI3d2k0aVVNcUNt?=
 =?utf-8?B?SXExM1dEUjFVYnFZSlpQY3IwSkc0S3V5dzRyV0Vtam9MRTFVZFJUaHUxQk9P?=
 =?utf-8?B?MTBrOWFoZ2JhbjF2c0hHc2tNRVE0T0FWeFNLcDNKcWZBSXJNWXlpbkx3ekhP?=
 =?utf-8?B?MlRLSVd2Y0ZJMTc4YUg2empWclZ3eFpNYzVUaEFmL0FvNE9TRDhISG83QlE4?=
 =?utf-8?B?VEQ2aVFKN1VSVnNUZUljekJsT0xtaFZHck91by9iNE9FZFRpMG1pU3FLUDBl?=
 =?utf-8?B?dTRWYnc3U1liaFdLTTl4TVBJbUVoeWo5V09zZHNKZVYraFFNVFZLNzhvWnhG?=
 =?utf-8?B?RjFiM0RuanY5a0s4TGlIbUI5WlF6VjJCNTNjRlB2VXZLUWtRcU5FYlJINFlv?=
 =?utf-8?B?N3ZzUENmT0pFVDZqWklFSHV5Ri9lS2gxeDJCVWJUZ09qWFg3RTkzRFk0Y1ZP?=
 =?utf-8?B?Vlc3cWVZTVlJc3pOZitiS0FJTHNPVFZnNFI0eXZLZEZnSXU4OFExMHZGLzNs?=
 =?utf-8?B?MzBzNzg2T2lQUWc3VTZLcWZwMS91WXJJYThPd2pCMU9LdU1mN0pVK0EreWRp?=
 =?utf-8?B?R25KRkRGSEkyc1JjY0tlWnVCQ3lGSVdlNGh6OEkwaDR4Mmw3MHp3Y2FpVUsv?=
 =?utf-8?B?ckxHYmdvRFFwVjQ0ai9LS0hvS1BPV08wZUhLM3JDeml0cEFlTXYzVG9zaU1J?=
 =?utf-8?B?aXdTNE9BUmppeFpiaWR2ajR1VUlaSHJRa0VUVUVMUmlzcmgzUmNoLzVxL0hx?=
 =?utf-8?B?ZU5lZlQrazd1cENDQVdTTzRndS9veHVuMlV5b25LTjBxRENrY0grVTdNRWkr?=
 =?utf-8?B?a1MvZXpBZDZCVGt6b3RXV1llQi9uc3FLd0lZaktXZWhUd1NVMWFUSThDbFd3?=
 =?utf-8?B?WElJUldRdXUvVVRsU29DK3ZiaFdTUzhQcW9xaHZyMDNNMjlUaGd6Szk2UGlV?=
 =?utf-8?B?bTBTSktYZzh3Ym51M21jVzM4bVhDRkg1M2ZtNThJeFA3RUlOUit0bkNoZWs2?=
 =?utf-8?B?aGJqNGFGaHE5Z3BHQ2hFYmNvMFlzbWc5RVllMjFsU1Y1MEU2Tm5ZYkxPVmE1?=
 =?utf-8?Q?uP+Y0FZFMyiyzczo=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a7a5c6a-f8ba-4a0b-0b7c-08df4fc80e33
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:27:56.1456
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YDF2VmLfMHiRwPkNI9O7eLKPRBz8LDSRKUftFfCfIhj/pK6vuII9sF/pOM6eecY/X89mUJOhUPssb5vDFqa4zIUj+PFL7/OIDtt1yiCufMg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: QB1PPF8A95578C7

On 2026-12-01 11:14, David Laight wrote:
> You need to get the casts in the right order.
> The quotient needs zero extending to 64bits before being negated.
> eg -(s64)((u32)task_by / cpus)
> or 0LL - (u32)task_bw / cpus.
>
> Although that is still only right for 4096 cpu.

Right, with that order the negation is correct. The patch already
negates in that order, after a 64-bit divide:

        -(s64)div_u64(tsk_bw, cpus)

It divides on 64 bits because of the limit of 4096 CPUs. A cpuset
attach reserves the sum of the bandwidths of the tasks it moves. That
sum can pass U32_MAX on a machine with more than 4096 CPUs. v13 will
keep this code as it is.

> There is also the RCU_LOCKDEP check.
> rcu is usually used lists (or similar) that are followed often but
> relatively rarely modified.
> I've not even tried to see what that is about.

The check asserts that the caller is in an RCU-sched read section. That
keeps the root domain alive while __dl_update() walks its span. It does
not stop two CPUs from writing the same extra_bw at once.

> If this code is only executed when cpu 'move' then I'd have thought
> there would be minimal contention from a single global lock.
> This code would then hold the lock.

__dl_update() runs at each change of total_bw, not only at a CPU move.
It runs from __dl_add() and __dl_sub(), on the paths listed in my
first reply. Two calls of __dl_update() can only meet on a CPU that
moves to another root domain. v13 will not fix this race.

Thanks,

Mathieu


-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
