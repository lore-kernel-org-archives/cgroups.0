Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.193.142
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796137929;
	b=XVCjVRIk6OqHHy5OLfwV/v7cTuFjDnKurOEWbLBR+gXRDaKKoyHu5hue6j5jSj5qsRtb
	 YrNS7mRbaz+7ueCJWWrG2dtR4d42WXn6pqOUeMykPDAwR9hY5I4cjBW+bE4lc+YNkqozd
	 /7yXo0HOmFLdSUDwdYjz1ef70Mc2Jrr/0NzP5wPbyt0uyLDdxHTcCpcJYSfmqQTlDZV02
	 U6JFtbnaIVjjLxSI2Vex2qx3LFuQA/Gj/AW+Pp4fZTovPHXwqaEJYDuExeySDrEBPop7h
	 sJRCiedzdyv1fl7n8R3AUE8BtUXSSHQkD1T5FSm/yD3pxCBIERaSQ05bv48RHX441vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137929;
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
	bh=gPAoYstzdTMkrF2hF+mh7r+ePcJv/7L9srWQIL9nBp4=;
	b=a+isu2M1Bb3WutVOxGIVJiRndS3JNKsWk5VC8NocvP40mnFK9H6lQdBtCXFUIUDJ1zqF
	 Rl6tzM7N53XJ8Jl/s8pzz/O+EW6rlmnsVndTpwl1CY4CQJdWA2WbVDgF0umHqZeuC2Mm/
	 Q4uUsgDsGRkXxXkcNW5qbITpX1nyJOh6zsD9Qi6KT62oXfgLL19FO+wrXGuHJwc5HC+ON
	 elk1Q/0cDVZQXuPCH634fs7GA0sh/uhwfsYWVicpLl1lSKrWFMl/ZyXnkE42z9WvPBmy3
	 oXWDPk2L9gXOh+PMsTZpBVC5gFSEZWKw7CMmQtq4tHkbzcV2DGyvQfIP9MmyUZRadWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=JSRST4IF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.193.142
Received: from YT6PR01CU002.outbound.protection.outlook.com (mail-canadacentralazon11022142.outbound.protection.outlook.com [40.107.193.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2952606A332;
	Tue,  1 Dec 2026 15:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2952606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=JSRST4IF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e982F99ikaB1p2cvnRmjZ4o2yUQ0vLQwl4dtU55ESwkqNL2gTDqxfs3cPnBiCM2JLqpRWbSjUOHbSafLvZgO1TAMFGXQpIjzRVG/iMijwmEqz4/TMrcEtv5iaTC4M5HYAuiBnIlccvM12HUseAsubBL/hWmhEGnORSC8FOfXm4XKkx2sZnTTaX79wBygzqrY7zjae0tGFpIJk1BA6bZMxzkFooFFTASFymanaxW1wfRjSc9nFUXwVtiJKmUTFBGFYa2rEzlT8EYdpEgsGhQIkW0T79UdPXrfNcGbFzu4GKzWFdp0gk5jqplI8fNNfeaKyFB1g/ewujQhKiOSaQ/TLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gPAoYstzdTMkrF2hF+mh7r+ePcJv/7L9srWQIL9nBp4=;
 b=j47THkdAQdpKIDLE9YXdkDg08rAKnD44aYFGUyUC4dZuvEvhFXWfkV7khVXRV9+ZNVdshhXWlsaNU48UX2m5D2y/VqGc2WxVotRSfmRnHq70JEuYuMSLbZwEkSqrmVYHqJMs76zzdJVMmPS7w9FZyZSikeqWUnIEpKufHGNWt+WEfOoSYtBY8KPWrlnwmZH79jjJkurceOjTPJDejO3W4gJwv9fPu26MgUca5E8uaPRKj88qAhJ7MvlrGB58aRUZKhuYpMYJP3STVvzKHGiNRIhi2Ve1ulF0AFgeuBk5eGGUzRrXwA2+cV3ThMfthUygJRulAzlO0zozpHAQmtFgtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gPAoYstzdTMkrF2hF+mh7r+ePcJv/7L9srWQIL9nBp4=;
 b=JSRST4IFNqF2BaAXx5rg7R5NM7cQu1YSmWT0wcVuQBmwuo6xl2HAdH7RcaKcryqP8HzvXf1tUV2eAHimzUP3d4O4cD2o8/X8MjA3BVeRnYkEYGs5aFCloImTwZftSArlKPGHg+1yO4jtcgo9KtenracpX58+Wp60r6a0FhciXJoztyW8bGd7G7V6huZJ6hQZ821Q+M7H3CmuLPQwSN7MC7v048fck31NY4uks8+FczG29JvdjdQFpOJYDsnB9CXlp1oJYJIwuFHfPK6z00p32uYPKWQGAhP6GLC6eRNdYGrfO27pLmxo9An+VGVCvcQAOcSs7goayBxkNZ/7mAeuMQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YQ1PR01MB714592.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:c4::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 15:12:07 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 15:12:07 +0000
Message-ID: <b0e03d9a-86ab-4af2-abd3-c15ddc04b9bd@efficios.com>
Date: Tue, 1 Dec 2026 10:12:05 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 25/43] sched/deadline: Count the 0-lag time from the
 next period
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
 <6d4923bb2cc2d45c2b06e81a9246a77bb9c60cab.1795771148.git.mathieu.desnoyers@efficios.com>
 <aw2oiW0VDlbUiq7N@jlelli-thinkpadt14gen4.remote.csb>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <aw2oiW0VDlbUiq7N@jlelli-thinkpadt14gen4.remote.csb>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQZPR01CA0092.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:84::11) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YQ1PR01MB714592:EE_
X-MS-Office365-Filtering-Correlation-Id: f929c4bd-f43a-4eea-ff24-08df4fbd76d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|4143699003|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261026121527099003|261022105027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	oUhES/iIVN1K06NyR6jgv6sPskQJ6NcJUZdrNUHrkomPW38Pe6qdH9QJHt8jpcpWnXLKpYSSfzrk8G92fUI1OBBLTBhQ2jyJu1jHlYD/l4eYm+oiR5w2wxWKJFsUe0Vj+aTTf0LxJs/ew6t9fvA0PI3U9WZzcjMFG2AVkg+7hLvBoVdCnqt1wjzAxP5jiFpRCnuVGzWO52RrDB7Zm2SeSZ4LtsyJZIJZBvRf8ky1JIdY9F9hZcPv/VSQHdBs5uf0hVpmek3mXT2AwtpZPsc83VKJx8Q5JjX0tXnIQMgmMJFPVaYQu7u1eydhijuB/eV6jRUV95ZDc3FYTrgK+2Y3o1WP9cbOyd+ycfIGV8ZzMXGQrjXQs810bPyCkLLywKMzJHcygxZqCSnSFVQEdC6Wa8bUHvfYDm+HBXm5xMhnq/nmOPNFevz/sg3r6tCvXxd9f1Iu/TriEdAE4KfZw+nGZUuLP6hY2bAEXQA8q2UN6QiUAlc7KszAVsWwewlrOa/0Kbxi32Og6aOHZFN7/jDQJFexs7bdsHtK2gh8mzmnoxhQkqL0ripYkcaLzGzsxfdFZyJvuu12BNigpHsuzX8vfhN3pFtuD9WS6QgS+xAVML4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(4143699003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022105027099003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WjRFWHJRemdCejUvR2VpZ09sa3YyaGtRMnUyTktnVHEzbjlaQVFsTU9sb0hF?=
 =?utf-8?B?RUxtaVJ6ZXFnSzliT0NZVDlES0pWWENEcy9ZajZmSjdZTlR3eUo2bUpEMHpl?=
 =?utf-8?B?czhzZDRxdWc1ZzNkdHoyVEd2YkVUcGZ4UC8zVFJHTGRpcmIxa0YxazNtNnlD?=
 =?utf-8?B?Q3pOK25raFpYSlFrd3VIVHE2Z0FaTVVBSElMaURxUE9JemVyT0p6TXBSTzNE?=
 =?utf-8?B?L084T1RJWEFUcXNMOVR0MEl4OUdhY3ZuUFFRSlV2dDFWRmVXeUZFVWlmLzFq?=
 =?utf-8?B?dFVTQ290MFdKNTNzaFVHY3lYSEY1NHhWQUF1RHF4dkx3YVF0aEd4ZDlXbWk2?=
 =?utf-8?B?dW5tWjU0aDgyejhZaTBQYlpDZFhSTGQ5MjRhWHYzQjlBYjI3d2gyOTZvaUl2?=
 =?utf-8?B?TEtGSnVYbmNiT3l4QkEreWl6ZEJKUDBlM2hDMWdTMFpvQ09DdGpUeFExSnB4?=
 =?utf-8?B?NElPZEpYUVhHaHdEd2pINmRpeXlEZVZVdnduRnhQbEI4eWcwQnFtR2ZHYmo0?=
 =?utf-8?B?ZVZOcXRROE1hNDI5emtOMEc5NjlFVU5rcDU4MzJRc0VSWHpxM3JyaXZkOW5S?=
 =?utf-8?B?R3hLR0E3TTYwRmh3U25zb0NkeElEVWswRzRsY2s3M2N3ZHc3NUREWjc3SFY4?=
 =?utf-8?B?NU9VZDE2dmlPS1crWDVzRkFoekJEVDNoVWlJSDFmaXpiMDJwQ0J6bFBON2ps?=
 =?utf-8?B?OFFxTDlEM0hWS2RucUdtbFlQZWFWeitnN1RCdU1hVm44S2lqNmIyWVoxT3dq?=
 =?utf-8?B?UHVIWGJnYlM2MFljVHdVOXBaZko1TENLV0xoYWRBQWFsWUV5NldYZmJZRUNt?=
 =?utf-8?B?aVBsc2hQM0Vxa0tiZFc2dEdPOTIwT1FRMG5zOHp6am42Y24xSTNkRjUxODdW?=
 =?utf-8?B?NzlWWGVCMS9MOWFBZFZGaW5XMDZ5eENBeVg4bHVCNVRaa09jVm1PZGZQWkdW?=
 =?utf-8?B?enhwUDFTRGZCaThldW40YkwvdlZIdGtmZUx3bExsWklxMXhhLzJEVTNYTk1Q?=
 =?utf-8?B?QmI3d2p3d3FNTlNLUGd6N2lFdloxZHBjdW5UUEhkSTIrMkJnMFAwbVYwZHBr?=
 =?utf-8?B?cFVFVHM3RVkvaXFMU0hqSFY5NmNWdUdMRjY1UnNDbjVFUEFndGs1L2dmWWls?=
 =?utf-8?B?elhtampEMTdWbUE4N2pFemxidWE2NW1NcU9HV2FCREVuUWxDMlFQN1AyL1VW?=
 =?utf-8?B?NHc2SUhyd1lKYkFJWUl5VUI4dG1XUDBqNjR3WU9ISi9VOW90VXpsUmF6UElh?=
 =?utf-8?B?a0VUdGJZZSsxRnNUcnQ4NTk2TlptcWNFMWVLZlBFZ2x0S3gwdTNqOXpPQUZI?=
 =?utf-8?B?Z3R1Q2prMXg0bm5CMDFidmY5ZWEwWXdMa2JDV01WR3gwNnlRckhDaDhLdGh1?=
 =?utf-8?B?WDYvazhEUHRQbFF6emJ5d1FlZFhMa0IrWmNaWjR0RmtBU25HZkJOZUpNVUlx?=
 =?utf-8?B?N2xNWTd3RklEMHNjMjVvdklpNHlpRWNuYmU5b0J1T3FPcTZ1KzkrU3RSd2Q0?=
 =?utf-8?B?TlNEdHJMMElEazRucFpPbGpKLzk2THhKYURvbW5EeGpwUFBTNHVPNVRuWXps?=
 =?utf-8?B?ek9UdGxYYlMyR3IvdTBqMS9qUnVsQVc0R0E0c050QTZURFAwQ1Q1Wm9zYzMz?=
 =?utf-8?B?dmpPZEErS3lIMS8yZXB5RG05VnNQUW5DNU5KMUsrTGZhcGFuTDNDK212Y0tZ?=
 =?utf-8?B?QUZNcE45RG5qV2hmcVJoMUdDYUY3eUM3d1AxdmMwY3J2Mit1b21QK0gwekcx?=
 =?utf-8?B?bUJUQVFlZmNsNXdadnNjczRlaURNTkQxMUhGTFV4RWVESGtSV1I0aHBVY25K?=
 =?utf-8?B?bU9xV05vemtIRnFEOTM5dTBqb0lYMFNwWVc1UTJEbUp4UHZHZzNJbVhiNjBi?=
 =?utf-8?B?RmVTRUgyQ0Z1SWZHY2s3bGZjSVlmVmlJT3BJT2VpeFVtcjkxSHRMbENmZUpu?=
 =?utf-8?B?MkYzVVhGQkd3WkFuR25ROHJ5bVJQVWNVamRhZFRxZlc0WHk3WDdhc0tRbTVV?=
 =?utf-8?B?QUZiazdCTmNkcTBWT1UrZ09zOXNVZCsyT1RUNGIvVlA4WEhqL1BkbzAzTUdI?=
 =?utf-8?B?bnJtZzJDcG9EWmJGSE8zOVAycW8rblF1RTRvV1MvZ0dhQ3AvZUc2RndQc0lp?=
 =?utf-8?B?cUt5UHNFalNHdFhPdjNVTTRNVTRtUXV3aEF0NnQ2Q0FTS3FsMG5pb3JGbXFu?=
 =?utf-8?B?N0ZncFI3S3Y4SHdVSG1rWmFobktnNGxSa1pLVVVkaStWV0N5b2NPN29zZWp5?=
 =?utf-8?B?eXdtRDdnUDZBRXp3d0ZTZGg4R2Q4OHVDNWNFWjF0T01zemZCbXFJemlJcXJI?=
 =?utf-8?B?c2t6bHpDOUcrK0RoeXRxdnc1eUs5dkVRd2lBU1FqY2J1OENZYjRnUllQaUhj?=
 =?utf-8?Q?PXxR77PsI82rCi0U=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f929c4bd-f43a-4eea-ff24-08df4fbd76d7
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:12:07.2068
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qmpwWsvbU/yOyBGUowEC2L+j48bKINz0vlYuOXfCSJ5R2m8p5I572wrYsNakMm5RuEXk5LyBy6jbJdIgopuMT0a4/SrpHYekCXaRiKDr1/Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YQ1PR01MB714592

On 2026-11-30 11:47, Juri Lelli wrote:
> Nit: the patch also makes dl_check_constrained_dl() skip a task with no
> period yet (deadline of 0), which could otherwise be taken for one in
> its constrained gap right after boot. That isn't obvious from the code,
> so maybe a comment before the check, something like
[...]
> and a sentence in the changelog?

Yes, I added both. The comment is yours, with one change. The task is
throttled only while rq_clock is below dl_period - dl_deadline, not
below dl_period. That is where dl_next_period() puts the next period
for a deadline of 0. The comment now reads:

	/*
	 * A deadline of 0 means the task has no period yet: this enqueue
	 * starts one. Skip it, or the check below would see a deadline in
	 * the past. While rq_clock is still below dl_period - dl_deadline
	 * (right after boot), it would then throttle the task until a next
	 * period computed from that 0.
	 */

The changelog now has these two paragraphs:

  A task with no period yet has a deadline of 0. dl_next_period() then
  returns dl_period - dl_deadline, which is above 0 for a constrained
  deadline. Right after boot, rq_clock can still be below that value.
  Counted from that next period, the 0-lag time would be ahead. Make
  dl_time_to_zerolag() return no 0-lag time for such a task.

  dl_check_constrained_dl() has the same problem since
  commit df8eac8cafce ("sched/deadline: Throttle a constrained deadline
  task activated after the deadline"). It sees a deadline of 0 as passed,
  and the next period as ahead. So a task that enters the class with a
  constrained deadline right after boot would be throttled until rq_clock
  reaches dl_period - dl_deadline. Make dl_check_constrained_dl() skip a
  deadline of 0 too.

That hunk fixes an older bug, so the patch now has a second Fixes: tag,
for df8eac8cafce.

> Apart from that, this fix maybe should go at the top of the series so
> that it can be picked up more easily?

Done. It is now v13 patch 4, after 23, 27 and 20. It does not need
them: it applies with plain git am on the first series alone.

> Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Added.

Thanks!

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
