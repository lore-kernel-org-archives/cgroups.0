Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409525;
	b=5DRIqfSHA9JpQCWrQkSdYVeJpCaW/JQkM0wu2+MXARKJTFge75VyA6flCBfiNFdkplPE
	 oP4KJcnhkk/2AqXVARpwyElEksCMooDOV8JtmejqB0Mb6P+Zlrc4tXwpKtFaGbCrPpz/H
	 3COAucq1rBvlZp7XOTQxEh5Lb9dz5MApAvQKnO90ZV0bt4tj4ivSygRTJsa76xKUAvJbb
	 4apTfhrr4LzPwbv2MiWoeprthn7llkgYUPX5SCwZLlZk4fIclYA/KYHLk2snLor6g2GWr
	 hLSOjdibbzvegqaAIpwaJwMn8VdsohmW71CRBOGreE0x1q3pitnj3RXTH5m8CyZOC0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409525;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=JvMO/0NKKhRd5fHuFEcSrYiBVPqUlWJt+80u661oviU=;
	b=Ef9i1GcoNaGaDspZ/Jocj79Zcg3VwIsUlHHddzMpZHD0MdHMoLsOdaRELc4MWO4JHVU3
	 13qiM4m6ytbkSl5IkJLcS8ooLmVSEijN5K3HfAbDxfvi7Jj62YM1FjF+2tZfxmVNcLaTV
	 u0sm2LaFvb4emtte0+9dF9NU922ubFaa9vOyqxE1p6nGtfEyktHbHQh7xa4ft1E+eSJL7
	 FnE/ZcmLtG0d4KyEcLqF2j2Lfu97EG4Hb/V+XgSRpt6nkz3wfk5hxnKCF46XldfnuOMbz
	 FWkEUrklqnc39lCMiqFoNB5XRPDrv8/aFhPQcdiTlQr8FrClzS7BQeLMqL9nPHvJZmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=jfSlX1gl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.109
Received: from YQZPR01CU011.outbound.protection.outlook.com (mail-canadaeastazon11020109.outbound.protection.outlook.com [52.101.191.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1184606A32C;
	Fri,  4 Dec 2026 18:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1184606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=jfSlX1gl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MDH5IoLQPT03r6axGVEf7VuWjbHfFW88uAr2lmYhy5q0oNXalq8cs7F2BoUmP9M7W+7fgi7JCGCdT7nGaZSF6TDdugAfYjuX0oaXUiUSk6/+Qks9ivl3N4kLJqEASmt9/cdAu3yPggzgg5S7l46x3dQidl2cljSvCeoqXapBpcFCOfmdP5OVH9//fgeQhxa1izhEjKzRC3P2XvfpkyISdNwowRoPTPOH8iYIbvEK4g7oTrLVuE76lm786DLQtypoGcQ4qbp0Pt9XWmfdoCCUBIKOQEw6H7YAYY6IZyGv4elToH2Zk1I1fPoNDe87EF7dEgYOZKtezC/Dk2OUd4fK8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JvMO/0NKKhRd5fHuFEcSrYiBVPqUlWJt+80u661oviU=;
 b=ULP7IOfcs3HkmkiPgNe2m6LyET6OBVEuHJKjajjBlCl2Lwp3ZGhZCOnNkX1pMVlDsvBWtCvImcegLveI12XIoWYF3JHkFlmuDr53L9oIM7mph6K3vsjkAjGrKYAL8i2k92tixvhvxjGmt99Tq9a1gsx0ANrkJuadbqrFjhLZWvsMHLJqoEpLezVtkXnuZmvtXn24Zvv8rqXCZsP6URpm5nlNXAhq5Kx9ZZqDmTfQmrt6gLf6Dczk6BWjrCkGhRfjii41JNvQ3c2+KUcZ5Hl5qIvnlotqOBVV4QwK3m38pZqoJ+rk3dHHc/v7AGuZ+3dWk68xwgFx7LwLH1anaszxcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JvMO/0NKKhRd5fHuFEcSrYiBVPqUlWJt+80u661oviU=;
 b=jfSlX1gl/Y3B6vMxvb85U2AQ56nXYkWhn87i/0v2yqkko7+f0fDFYBy1vj3FcF2RP2uB+IWUTq1N4SsLmUGCJ/Rk6yuNCI9QJguFqgYaEfrublcHUZvLmEn5ce6zW2J5g30SHpjpmW23UKgRW5xqbyZ3vDyOpAnD6OFJvCN1T3NID3XWn9ZLfup6mk9QWLA13qBVhFjCFatmYcLW9zT5FOJV5VdL7hMJ8T54Leh0FRlZI8BCOp9d9ESSE/oXwcHXp+OqB7/lL4mbxh2Io44pM2rmxbWaQ4C8AeLutiD4jHCbduOg8mfTOHCRBxEQN5WrSTpJ4LIXt7uKtYM6pOJHbQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT2PPF19CAA2300.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b08::414) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 18:38:40 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:38:40 +0000
Message-ID: <4ec655f5-d309-4db4-8544-f3600feff80a@efficios.com>
Date: Fri, 4 Dec 2026 13:38:36 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 01/39] sched/deadline: Hold a reference on the
 deadline donor of a boosted task
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: juri.lelli@redhat.com, mingo@redhat.com, vincent.guittot@linaro.org,
 tglx@kernel.org, anna-maria@linutronix.de, frederic@kernel.org,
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
 stable@vger.kernel.org
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com>
 <22d46c764dc269349e9d1cbb90c880d349974d2a.1796296313.git.mathieu.desnoyers@efficios.com>
 <20261204172648.GY2668804@noisy.programming.kicks-ass.net>
 <3de69426-43c6-4fd0-9f21-d87df7463e2e@efficios.com>
Content-Language: en-US
In-Reply-To: <3de69426-43c6-4fd0-9f21-d87df7463e2e@efficios.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT1PR01CA0083.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:2d::22) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT2PPF19CAA2300:EE_
X-MS-Office365-Filtering-Correlation-Id: d933ac9c-ecd2-43f3-4f9f-08df5235d0f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|1800799024|366016|376014|7416014|23010399003|4143699003|261009223027099003|3023799007|22082099003|18002099003|56012099006|10067099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	9EHZ6gNdHf+vd/P665QH8y8GDrb9FOS40zLTZ3fLU+S06gMfgH+ZlN6Tm2QP2cTMGGGu1jbmDwd+AdImRSqFBmcQiuPnnShk4DvhxBmV17eSBajrzt5t/9PirrisKvrNOeliegZSQonnKrIH+fTJvE+gju8cX66NpSrmhTnY9fxQijsZt0RzYMzYVmbu4rCRXmdoYWHBSW0MUbVxFn93IuHQnMGTGqdhL2/knM//3xASKh7ecQl4WDtfDDdmKHrUunbuEHDcVKrMX706m70Je6+CqYZv8eyzTRd3hedktzPK3EwLk6paI9ZD5+u1CJrUgCyqBd8NLmYG1CGOs36fmKX6jZFI2q7cXaA/DmTTDdLMW+8TttgMgavQqSaOwE9birqt9KVpmuOkkwFN3Uup0hnigOS/2l1nBvE206emNM/9x/+k5Rx470fKjEKhNyIeDPPkPPe7P8Csj6yysXaJh9mAx37xooO2h6Ik/gKv+D9WcqJ7MmH8S6luBUCxUw0+vndQrPlf8TlEzABF9PPajuEMEqxxNXzaeWUwt7G/lF9WBwA+bEEHbFryhFUC9FWcFUgZoYG3ECpYKEJA19x9uq+H5wlCMsDCoUl2RFNtiYs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(1800799024)(366016)(376014)(7416014)(23010399003)(4143699003)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(10067099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T0dST1dMMkNTdW50UTFMUjBTR3FYOXZpeEpRT2RESklKSjUrdTFqRlptamFh?=
 =?utf-8?B?YjRqc1gwdXgxZkh1WSt5UURyWXF4ZVVqaE45VTE2Vy84YUNTMUhNdk8wODZU?=
 =?utf-8?B?THJ5ZWRjL1ZVT3lSZU1wMzhrY1ppL2pBMEdoN2lLSkFtT3BLRE9XZ05HWElI?=
 =?utf-8?B?TFUzcFJjMXF2WWFsd2N0REFzOXQrS1h1MkZ4eC9DN0dqRmRBQnQveU1pMk5m?=
 =?utf-8?B?SDViOUlqUXZBVkNHTWhuR3FQc0JRY3JoVFdlSnhiaGtKcG9rcGpvMk1UOExS?=
 =?utf-8?B?aEJYOFlKN1VTMDlnZTJ3aktJZ0d1OHJ3SUFOYVNQdTBUOENmRjNreXAvajlM?=
 =?utf-8?B?N3lta2s0SVZxY1UzOE9EUVBwU0tIYnpxclNMZHRTNFZIRHVwT1dHQWZ1TlNi?=
 =?utf-8?B?Q1lmMCtPS09xVFBsNmliSlpidUI1SHhzNWY4cjVkaGthbkhoSXRySkxrMHQr?=
 =?utf-8?B?aUZaTHY0cEJSb25JOFppUTBCL0E0eHF3UVJFQ3RKMDBsenE3YUpXTTA0akZz?=
 =?utf-8?B?WUh2VEVvdHM2QXEzazYxdXpJSmpuY2FXdHdqNzNzVzMwUTNtRlZVcVVFZERS?=
 =?utf-8?B?MWNhK29IRnBPaGs5eFgyRjBFU28wTnl2MGljYjNqdlBrUkZPY2ZHcmlCTnQ5?=
 =?utf-8?B?WUVkT2gyVzN0MzVwSjRobG5PVjM1VVBGcWMrU1BUS1FVSnNsd2VZWEljTFBu?=
 =?utf-8?B?V0w0bHJkNU5mdGYyazEySktHRHZWQ3JPMXNyOW56YVpkcklPUzBLSU1qZE1h?=
 =?utf-8?B?d0pyRjFPVG83V1pxSVBDODU4WXBoeEFsK2VoTld3aWY0TFFKWkUwNXkwM2do?=
 =?utf-8?B?ZXZGcm5lOGRVMXFsczdVejBqRmVRM2NjKzd1WUhjczJreWNtVjBIeFNtRkFj?=
 =?utf-8?B?WHRVTEtqSFNSb2ZwTjgweFVpNTNsTUpyUVo2S2c3alR2clErVStLOUdNM2Rx?=
 =?utf-8?B?STIraFZWMHBLditMeGkydURkazJjV05vY0w2TmNqY2MxZFNtQ2x0bDBBSzFn?=
 =?utf-8?B?dVM5VSswN004MUhvS0JQMDVRN3VESDFkVkszc1BtZ0JZcnBNRWVURWNkZkZU?=
 =?utf-8?B?UkY1ZUo0dmU1b1RlaFFzeU83KzM0WGg5Qi9BemlxblU2UUtpald1NTdpYUVq?=
 =?utf-8?B?SzBFU2dCbzNsVjhzUzhPZTRycnhKUU5aR1VDK3diZERRejR0aVpmSHhUMGNm?=
 =?utf-8?B?REIwaUJXTE5nOFF5RFliVm91Vm02cC85S2RmZm1XQlFNZlpjUHFYK2xmKzJy?=
 =?utf-8?B?cnJoZ3llUWowMmQxZHdiMFFpazhLSXcyOEZqY0FlMVdKMFNGSW80MW1Ec0Fv?=
 =?utf-8?B?VGpKaUNIOG8zdEs0eUlGNURJcllEUTVVOU1ZdUd6algzdWYvbWNUWEpuMEZl?=
 =?utf-8?B?Q29KVUY3ZlZYeU94OUd0N0llbnRNTlFMdFF1M05mWGlYdFJjN3NyeTllbEJR?=
 =?utf-8?B?eU5GQ1U1RGgxTnhWazlDVWhublZlRkpLcmJqY3MvNGU4Y2VRdG1pV1ZVNENk?=
 =?utf-8?B?VkRvZEgxaUh0eVgvaWZweFBDMFFNeWhMZWcrMVJTenNTOXBtSXh2MUVsV2lk?=
 =?utf-8?B?SnJLL2tENnl3WTJ5NVRBYnYzZDdRM0NDWnBNVnpoNmJXUGh2THJ4NXhJVVIz?=
 =?utf-8?B?dDRVZ3MybFdnZmx6S2FVVFFNWUJhMlNxQzZuMTFYaGRZNkV1OW5LcS9udGp2?=
 =?utf-8?B?YXhMcG0zVGxqLzZwcGY1N0ZJaS8wNERHTDZzeDVNbHB4bmtTcFBuSyt3aStS?=
 =?utf-8?B?YnRNcWwydmlmNXZXWmJRMUVzVXlHbml5eFl4UStibm1tai81YXU4TGpuYlc0?=
 =?utf-8?B?UWEzV0tMSHdRRWNUckFtWHRWb0c2LzJkeis4cVNCM0VyRStOL0lxc2RJVkFH?=
 =?utf-8?B?SGVGWkloRUVPazY3aDlWRTVIaHdpbVNtVVRpdUdqVWZxTWhZQ0ZqRmE0cnlk?=
 =?utf-8?B?enFVdHpyZVRIK285cklHL0JKQ3QvTWQ4ZE5tcFNzUUxFaEt4d2oxY2lUK2c2?=
 =?utf-8?B?SnpXNWNhN01TaUpPY09aR1dHcDZGSklucHVLOFd4QitFYjJJYkp4T0NBMDlh?=
 =?utf-8?B?aGxVZWowM0xUZE1MOUYzQ0t2TGMwb2Z2L1pBckQrMUxuaTd5L2dib0g5MnNW?=
 =?utf-8?B?Mmw0SFlHUXA3OFNXcXVJOWN5WUF5b2pNcndTZ3NuWktOVlpaMElobXVLWGZp?=
 =?utf-8?B?Z1Jzc2p1WHBZNmJWeklCdTZhY2R6dTdwTjRkR0xsYnB1ZElBbUpHSExXN21z?=
 =?utf-8?B?T1FNaVRBME0xQTh0UnRTMk40Q3ZRQk11ZTdhZHNDdlJmMnNHcyt0UGtXZ3hq?=
 =?utf-8?B?dzhkcUlLa2daVjg1MktBTzFkUDNqWnNLbmtSK2FoQlkxTnpQcDRZVjhUSEJP?=
 =?utf-8?Q?Hxy82t/EoLIqDZtlhEdVO1CtdvybjyGEIBGklJIP3Njtk?=
X-MS-Exchange-AntiSpam-MessageData-1: b9oZbhn8Oh1uTY5UjGNU80YQu6tLCUqeU+Y=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d933ac9c-ecd2-43f3-4f9f-08df5235d0f3
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:38:40.3349
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3BNYu4Q01pxZ/vKc6UyMpNaPU2abwayt32uQigQmhUW3Gb5AQZn3UkR6PukAIlnYcg686cxF5Qt4vYNXcc9kIVRt3g+8y56GbO4tiorTaKw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT2PPF19CAA2300

On Fri, Dec 04, 2026 at 01:03:35PM -0500, Mathieu Desnoyers wrote:
> The fallback itself is safe. The top waiter is blocked, so it cannot
> exit. The boosted task then runs on the parameters of the top waiter.
> They are not those of the head of the chain, but they come from a live
> task.

This was incomplete. In a chain, the top waiter is often a boosted
SCHED_OTHER task, with no deadline parameters of its own. After the
fallback, replenish_dl_entity() finds no parameters in the donor. It
gives the owner a deadline of now and no runtime, at every tick. The
owner then runs ahead of every deadline task on its CPU.

The same state happens without the fallback. When the donor of a
blocked, boosted task changes, the owners below it keep the old donor.
The blocked task keeps prio -1, and its dl.deadline does not change
while it sleeps. So rt_mutex_adjust_prio_chain() sees no change at
step [3], and stops before the owners below it.

One CPU. O and M are SCHED_OTHER. A (10ms/100ms) and B (20ms/200ms)
are SCHED_DEADLINE. L1 and L2 are PI futexes. A takes L1 with a
timeout:

  O                M                 A                    B

  locks L2
  spins            locks L1
                   blocks on L2
                                     blocks on L1
                                       M, O: donor A
                                                          blocks on L1
                                                            top waiter: A
                                     times out on L1
                                       M: donor B
                                       O: still donor A
                                     exits
                                     0-lag time:
                                       parameters cleared
  replenish_dl_entity(O):
    A's parameters are 0
    deadline = now

The "no parameters" branch comes from "sched/deadline: Do not
replenish a boost from cleared parameters", in the first series. Its
changelog expects the deboost to come "soon enough". Here no walk
reaches O before it releases L2.

I reproduced this on v14, in a VM with one CPU, with proxy execution
on and off. A third deadline task runs a 3ms job every 50ms, with a
50ms deadline. From A's 0-lag time until O releases L2, two jobs out
of three miss their deadline. In the control run, A stays alive after
its timeout, and no job misses its deadline. A debug printk confirmed
the donors of M and O, and the refills of O.

The walk stops at M upstream too: the series does not change
rtmutex.c. Upstream, O would read the freed task_struct of A. This is
from reading: I did not run upstream. This patch fixes that, but its
changelog is wrong in three places:
- "for a while": the owner keeps the exited donor until it releases
  the lock.
- "The boost is then only less accurate": not when the top waiter has
  no parameters (see above).
- "it needs a walk preempted at the right step": the scenario above
  needs none.

Neither v14 nor dropping the WARN, as planned in my previous mail,
fixes this.

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
