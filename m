Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797258563;
	b=RUMA5WexdSJyUfaNq4lGNv2+N0UHnmFfIFtTbLhWRXc8oRkGJT1UpKODFHnH7dIH8xUK
	 u37tECQ6+3ZhyD12m0K19hNH/7qmdI8Fibk+Iu9M8vOdFKQ32NbJdzvJcxUR5IOkpVKlU
	 bLcr4jUJxzkAwxmkmdJ4MAZC8JK9kKhdk/zot7gJzC6FrKdz9MvaDvvUauftjcNI4l5+R
	 a5G3QoxJgjGRKiG7qZRKAxwgdnzCucFH5gtwmIhe+iQu7L9Npj7znBEah0QyFQQg92J9W
	 H+1ZX74m2i9QtQucc+XV6KG810Y4I+lKRBjOeGPpLD6LMxqbunziQggkfH4KiEuvVIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258563;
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
	bh=QshUhtxHdvDY953fxHEtMXIDoKjl0Jp835aoRJqdpJg=;
	b=xG529+e3gE6hhVDk8dhYMnncKPQUpwI58CxIOfpC73jsdD6laTm0HODLQVQfQW4nvIJ7
	 6Sj64Z8Vx2Lype/BOUoHATFE4N0oJYxphp33DrUBfo1XRC9iJAGx0ppbvX0LRKRB5BieH
	 b34KUb8dN4FVXNndKzFx9X40vKe/0VYXhgELQRp6IsmimYYGPDJcD+wLDfPr5K+H7+f33
	 OOZ4SF49n1dTC5j3U7cWUUFLzla5xx0tbu0KkHq6+rI3Cmnbpn+PgjTz7MceUpbBl0Mez
	 OdS0jEMKZnY4MCeb22LYGQ7jqylfnlTM89bJeWY/1CT8iLyKOGJnGjcLKMlijL2cYmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=V4QvUmjp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.133
Received: from YT3PR01CU008.outbound.protection.outlook.com (mail-canadacentralazon11020133.outbound.protection.outlook.com [52.101.189.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1991606A31D;
	Mon, 14 Dec 2026 14:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1991606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=V4QvUmjp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a27+8+XGHzYp1ceClf4K0jxH4k+cvYXAbj1hlt6/k1pA4yGe75tAf9XzExJwxOlKLexY1KmCEwVOvjsZN2R3UGcCd5IADAht/aZe7iyfB+M81KPhQknCVwX6cTL/K6TWbZIlCYSqN4pUReTTlTtYDLa3xrmPW4ti34kXxtNg5mRvj8I5XFZyKPw6TCrs//wzEdKPqlerQVmqM/CRmW3F05jVSr2oA5r7fLzMkWv2jXFR0fk4aVqHMw69DLMVCsBA7gEGUh7zaMGgXjoqpsVF5sz41IAeBIbTCMnOUvuSo3uxLDCaZOZ3LizfFD7vYhR4E1OktEu0TQx1mbOg3LYvlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QshUhtxHdvDY953fxHEtMXIDoKjl0Jp835aoRJqdpJg=;
 b=FsuAIAlvYbE+DxSFvR5ea3fM4s+t6n9qWr5ZOlIGbwNZ0iQW6xV5vdsQvJotXqigRUvqhITXLEIMxnNXcvw9ocm2kRtd/vHln3GXlYN9P1IH+aZwNbFM0be/ybbOsm3OPBr9V/qIo123xYJSFMo1ca/iD7W0ZizpFtrsX7e3FTeycWR12hFl5MSndOYAt1Zk8Ryw6v9+HMIYzZi2NGFubQIs4owLvHMjWnuJpk+sEavJpZTqGUGcBbqscSI+AQOfmTMeiN5p8cWO80vxMNv2fRtbeJAQwApnR9fRfYwlzr4uFH77OanozeHY7Mq2TtN4VZgWrNE2H5kG/ljMcrmWNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QshUhtxHdvDY953fxHEtMXIDoKjl0Jp835aoRJqdpJg=;
 b=V4QvUmjp4h7+RDamY0+a23npI2/TfwXaoZUv7arHxwI0jxSNEbbl0tvPc3fHdIxxv2WNvGQgnC/S3LmX2yE3mw8YakN0wgDUckZD84dwtquQq0riNN2GXUOzEM2d0/J60xuF6PMXYKrVgBTOxD6x0rhcjthXTdYeXkNs8IfPogXNXBXTDHPFSzSM0SP9IPYR3MyvTym0A9wU+a2m6j7hy4kV6gSu0o+2GfJ+SoIpncsJ6lDOiK6KOQJ5bjA9bX/HTk0BB2fI835zy0doetXUP0ydXD/76zmGUkTAHdier1Vgl/ZiO6JRNZfcgtGJIx3kwSh0It9T1rfC2m1ZQd3D9Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YQ1PR01MB12013.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:bc::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Mon, 14 Dec
 2026 14:29:18 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 14:29:17 +0000
Message-ID: <0bec9dba-2b85-46ad-bfa8-cbb7e2c7667b@efficios.com>
Date: Mon, 14 Dec 2026 09:29:15 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v15 00/58] sched/deadline: bandwidth accounting fixes and
 selftests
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
 linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQBPR0101CA0331.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:6b::23) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YQ1PR01MB12013:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c7ee71c-f19d-4072-de2d-08df59eea2b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|10067099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	+yU0gkIPPJMfzO1e9egn5qWALLXjUVPS4/dglp702fYJF1FNrjtkKhOsnP7261ngFalbOb5+LUBNVXJ18MdmxZQZcQKZD5uGBg7BNHXgZYxVbXzIGR/UQc5bzMI4d7P33fkUfvJzwyvKgzDtAQfWz+V7Ai26IcdAxb4jQG/BVMixrnvBU4uhO1ujk0hO7NeKDN0s/AG+59gfjG+xcv/VkQlrAnODMrMLBhB4dZD8FFuW0JGTbc1YxNfBEQu7FJyHgxNBqBxIWT7kO6UveeQ0qLkomtLHnlET4ybD7X4/ZXXipqoyFmXgg1uh4S36kq+4cTPnoBS20nOk3Ll6dAvvwyyJrINpcUc262ahLrHXPUqlmLO7FDqOWFm7YwW3LMe7QMg/ueBxPobO2VVRkhtJvCRg90gGfvB39Ike2PaiLHW9smh+zMZPlBY0kaYGWTwaM5C7cVL38Un0L7TTk/nbTfTy9h+TV3o9jHnen9gqArhofjjxBgB0WwNeMdd1YHKIrepiTtNozDJI7qF2F6U280RyGtE6HJm7WyVDsimoJ9rkgZaAC85fe6rmGrC9yGhWak/pxa0IWE0BaaWvaxM4i53adOJPlbd0kcbUk6R9IDQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?U0dPMkZVY0dlYkNtbGl4Q3p5aVZsWXNoMGdsQUFLeTd4c0dHOTIvamgrOFVU?=
 =?utf-8?B?VVBCT3lPR1RwaWdQdjh5YXl5eVdWQjR2TzUyVnVoQXp3ZzRmaUJxbVRFT0Zh?=
 =?utf-8?B?T0xTNUtsenBoUzMrTzZMRjIrVFpJOHQreWdyR3NUcjB1MEs5T3pKdmphNXJM?=
 =?utf-8?B?MlZwZW0wSGJOVTBsUkRRZ0hTNzQ1ZEVzTXZSMWtOVlZBaisvWktHQTJIQWh3?=
 =?utf-8?B?TGdzS1haNUJtNW9iR0RlNSt5SmNyN3o5VWV2aDBaTjNPMTlGOUtMM1FZSEhN?=
 =?utf-8?B?WDJZSFNhSHBXLys0ck1BTnoyc0RSaWw2dnpBOTVyUktUYmtyTHhsQlE1ZTNH?=
 =?utf-8?B?SnVmY1E3eDExWFVpbHQxb2JtSVpjdDR1NXAxdUxoU0F3dVNHaE5sblRUZ1oz?=
 =?utf-8?B?R2RxbnJiT0dkMWJJcHFsckJTYmtXZ3cvUnlHc3AyTCtJTDk3N2lMdWMwN2NW?=
 =?utf-8?B?azFPN1NGRE9ZYkdJOVdGLzYzZDNDMTZ4OTRXcnFBZG1mcWtPTlZvMlNvMDdY?=
 =?utf-8?B?WVhJcnNvVCszTTZDNWNLUy9NK1JyVXF6THdhQzcxb3dIZlhLYm1uMHg5MmNZ?=
 =?utf-8?B?V3hsNld5NzNPeDYxS1MxcE8xeHZvbkx4aHE1VGZaSlNtZ2FpUE5SbmxiNDdJ?=
 =?utf-8?B?TVU4TEs0U2Z3V1VwWE12QmY5dGZOMnZSMzI3dnhBcHVsbDRFUEx4KzBRblF5?=
 =?utf-8?B?ZlBVWjAxbWduSmdGeU55eFdKVmo5QWg2VTJkVlpOQVV2eGh1YkZGVUYxc3Ey?=
 =?utf-8?B?UXJXWHNSdnR0WUFZcWU0dE4yalJ1aFkvN0J5bTZkWVVQSXczd2xnMTdac1hC?=
 =?utf-8?B?Y09jODgvaEw1ditXNDlJTDdvT3RzRURWNTJTVExaSm5haUFzZk4zSk1CZWJx?=
 =?utf-8?B?dXRXN2dPN1dPRHdjMkJ5TXJhb0dsWlFtcjRkQzFaSjZuOWNaNkhuSitlTmk0?=
 =?utf-8?B?eHFXMGVJazZieFlhOGF5VC9PbUljRndlWnd1dFdyWU5LNCtqcENWN054ZjZU?=
 =?utf-8?B?QW5MTWY4VXZrSHZLVER5SXo1NnpDbUpJOURXZ2hWbWZpakFMd20xMjdnNTN0?=
 =?utf-8?B?cTcwcnBJR3hYR3Vzamt1enRQeHl3L2RIbWFUMDJ0UUYxc1ViUkNKV3BmUlFR?=
 =?utf-8?B?NVNtclFRdnMzZ2ZkMlJERG54Zk1xdi9remVESTFiWnpKamlnSkhIOVgrd2w4?=
 =?utf-8?B?Yko3S1JBSUMyZlFxK2FRd2hWc01CSGZjUWxMbjJucUgxMlB4ZTE0T25OTnZI?=
 =?utf-8?B?V2ZqUFM2endRTm9OY3Z4MEhDckVCdTcrU0Job3dzL3lobnU1RWIrcVdTcnQ0?=
 =?utf-8?B?YVRVRVdWN1VLR0pwT1ZZdjVxWlNFejI5ZEVwcGc1bWw1ZEw5dU5SbCs0emps?=
 =?utf-8?B?QURsUHNRQ1U1SGdFbHhKT3R3MDNuL2dvaHJKQ05ncnNaZFNsS1FnR2hValhl?=
 =?utf-8?B?VFhaN1JPL3BXaGFjTWwwUllmczR6eHlTSTFFaWRzdEZwd1RROVE0MjAyL2RE?=
 =?utf-8?B?Q01NbkVQQWpSc2Q3eTBPUWVjZmwzcXJwV3R3NWorWlRwQ0pUQ1J3NWZGTWQ4?=
 =?utf-8?B?Y283b3NTeVVDSVFRNnZMYTZiODNHNFpEbjdyV1Q4eVpoUkR6WkJONjNGWG5j?=
 =?utf-8?B?YWd0N0Y2WERMZ0wyUnU2MXRrbWRDekpoVDl0SjBtajB2UTZCZHdSak5CYURp?=
 =?utf-8?B?d1VLVjA0dzFuVXVyZmUzTTA0SnhMUU50ZlRIeXowTzRiK3BJaXJwcHpidHdi?=
 =?utf-8?B?Zk9obUZUaVB1cVMxNTdtWnhIT1JSQllEK0VWcnB2R3l0ekpsTXNsMTFzRFFE?=
 =?utf-8?B?Q0dydzF5Qm9VSXZVNG5HYVlvMzJDeXdaaUdqc1QyL2hKQWZ5aHdwdjNEb1NV?=
 =?utf-8?B?VkJ2VGhzRTdZMFNwcG1uK3J1aTZ2ZExVYnhLZEZXS2ZPZ3U2Rm44ME9PY0VV?=
 =?utf-8?B?OW9MMGs5Umh5UEs0ZmdlRnJUbkx1SDNSL0orZkNQdTNLa3hUQVd6VzBHZkxO?=
 =?utf-8?B?R01WUWtMK0RaZEd4b3JuaVk0SEcxU0hPUkJtVXhLYXA4RUJNbkdWZVdUR05q?=
 =?utf-8?B?cE5XZEtqN0tUY3hpZHJiRnFkOXNLOHIxdGZsUWM2OTRLVWQ0Q2ZZTFRLSFBX?=
 =?utf-8?B?OEw1VldReUh3UFVidkVqZnFSNGJUZysyWlMyZlpRbDlBeTVaMUtwMnNoTFA2?=
 =?utf-8?B?bTZJZlBSYnZUZzFuaFJLWVk3OFVPL1lBajZiK3NnLzZrNmgxVEdxOHN1Ukx6?=
 =?utf-8?B?c0FKdUdxaE9ra2Ruc1NFNVZlMjZodDhMOWN6aXdVbW43VkI3YlhrWWlJRGtV?=
 =?utf-8?B?TFZIaHgzN2JJNlhjU0d2OHA5MlpZdWtOMUROM3V0UFBzWWVudVdnMGIrNG5T?=
 =?utf-8?Q?BFOhrqO4ziJ3dESM=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c7ee71c-f19d-4072-de2d-08df59eea2b8
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:29:17.8252
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EhSAUbAIoyQy2fUQL2UyBn+MmH6Uw0jnSyYV899NReN9J7NGJlxzq6QD/T/KEzHbXarFp3Im+azcm37mFR3SdrfnhztTiRFGjXEKBCoKhf8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YQ1PR01MB12013

On 2026-12-11 12:02, Mathieu Desnoyers wrote:
> Hi Ingo, Juri,
> 
> This is v15. It fixes bugs of SCHED_DEADLINE in 42 patches. It
> applies on tip sched/core, which now has the first series of these
> fixes [1].
Note: Juri is now back from vacation and asked me to repost the series
(v16). I will reply to Sashiko and proceed to send out a v16, even though
v15 was sent not so long ago. Sorry for the noise.

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
