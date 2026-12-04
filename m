Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.99
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796407422;
	b=kde03k6S0V39FrXvEtSTHO8Yc2E2CTpcdA7PkQZUJW21VtkCt7hvyIwA6ESnGrTNYQt/
	 CSn8a3lzDXiofZVcOvD7av/Y/eKNVZP/Rw/UOPMn38hoALa4IV5yxFYnhcN0+lT/cg6Zi
	 hLaBwp37EHtBvVGXmVUTTt/t5JrItRkclWe8lQt/5ooPHJBxQFc9Ca6UehSDHO+kZKW4L
	 LyhC9iWPishVcihmADXNkM3oV/K+SHwnsl9xbE5kF1Lv5moxlYxzJBXDQ25ID7N6QDjWO
	 u8eK5OHZ0ISozv/dFzC7XXIctmv4ZO9FRJd90u8Ug64EZvfT8oXhRHf9/0lr79nqSEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407422;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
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
	bh=f2fWdWJs1BXqeIWjDbqWfI9MDts00nY2It0Y8ilYUSM=;
	b=OkOVEZ0HCuCuYhP+fmKie4yVZA7ykcLgeocBJYGlOEz98JID08LbtKIFKUa2gtbzK97r
	 eoTUUEsYgkv5A727tlw4K4A0dbtFberFAUPsxAGUV1MBy5iM7+n0YUfyMH1nM361B4en4
	 WVdZms03vIEap6nskJsLnLnvyjJkgV28htUxVxllL4SAJsClDZ0SAj9dob3r95mAzQXiN
	 OrvlvJ6kiUFsmkn/8TbQr5ku99GMJTdEMkzGQnPpeJnDnJWlfS/4iA7E9pweWsdt7IfF8
	 qFgVhqPtA6xZhoOAoBd2u1V5Il8dQUFKTxLWxMFCTsDyoH9x4ZOV8EFuQEZ7BwVE05w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=YfihUKSo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.99
Received: from YQZPR01CU011.outbound.protection.outlook.com (mail-canadaeastazon11020099.outbound.protection.outlook.com [52.101.191.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2178E606A330;
	Fri,  4 Dec 2026 18:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2178E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=YfihUKSo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MvTK8zEPclzWObgKVIp8YpEzskbyZlO1UttPqfXF4RKSWFAHAdkXcE68/l0yhJd6x0Gzyqun4GNuPnWapcMyCiE+/Qx5w8Ziw/GhEmdBub2QxYfa4QpUwZ2KG7BznPFA+sU5NLd0/fhi0KVuZ+l9n/8shJyiD5M50ZwQznZjJZyjABvBlJc/VDgOzwc1haZZH3xo3AfAfRbFsQPf11dj+iApyh6yOsA+xVphLw4y9OXIZuNFpTIpcZGJVmWuQvSnPpnS6gtwwScxCOuYP2vkJtOWRwAakETTkzLgUqw3QapbgOI7mBB0xewR6pswk3ZZCGCpIwqk8PWtLJJpvDghuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f2fWdWJs1BXqeIWjDbqWfI9MDts00nY2It0Y8ilYUSM=;
 b=ujZSpLwwURXIMEn7kEDhP+C0eGonhpeazH8LCrA0RbIQyCKgroReiefUh9NHFRywmnYOtoUPaiIdp7M9urVkSEiqrcyiWvKWdNCA38m03FdtOnSfWCmFUfrzEIbOIBqc/8IOQteiCn6SjKf0fA4v/1YVl9wAtHIclgCBKN+ookkPNkJwr1dYDPwuZDDNClCHNeH1VWq5VZG1X2IRuAdg6IMXX/0cgEkVcpMKYn8fs7QuRub5bahPZ51kxI8oncOyZ6p8bufApAmmnop88qOisVFCvP4SQ/gY5z3PLwqL9tL72d5H43Jk4sg5ZWjV2RZoqu2OMCHkZc8ARbPP7+evBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f2fWdWJs1BXqeIWjDbqWfI9MDts00nY2It0Y8ilYUSM=;
 b=YfihUKSomO2z8Q11U2jklnnTDEJ2KB1UHlfEFaw8iq6WUlCq/lvRyqJCbz4psytkPbIlcrHZ4yiszgbJixTjD6rgxvmCqhVm1w0xXrD6SXgdsfxOFu7DDPBS3LqNSq5gKLxyzF8QwurE6jW/amygWK0hwOB4FLLleqZuJVEWxT9yLDPjnTEvdQbxlwujipaa7IeB/VICv3bTukpOXhaG+6xGG7uU744GstLup6WkF60SIbWwz9wAxDliZlTxJGCBKTBvw78HFak43N0Bs27AZPu6ETA49xNyCM1QPq49uJmtwvV3MUxbIFYTd0mtTn0PrihDTROwMB99yf2TOkqqug==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT5PR01MB555889.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b00:18::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 18:03:38 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:03:38 +0000
Message-ID: <3de69426-43c6-4fd0-9f21-d87df7463e2e@efficios.com>
Date: Fri, 4 Dec 2026 13:03:35 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 01/39] sched/deadline: Hold a reference on the
 deadline donor of a boosted task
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
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <20261204172648.GY2668804@noisy.programming.kicks-ass.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0126.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:d5::14) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT5PR01MB555889:EE_
X-MS-Office365-Filtering-Correlation-Id: b014b772-7031-4a36-5a31-08df5230ec32
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|10070799003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	uJOwwVP+62jsIiFxaittCvALbYrnppMH2EdAZYM7bD1NgcSni92C7LiN1y/KMZxNkD0iJWc91/snVcwkKzP2bb49jjeVkFvVlijvd/k+IG5Do8fyBkppYahYpHs0OusSpucwrFC240Yxf+B6yN3rIzpZNR7DKZNRqz04nq6xIHRAANZYes1w6yHF+vKL1wRHyOqsbJeuJ520PRPgGSxDDIuTh5Ufy5qLJ8N+5rqrz/wDs5DyBm+PDqhf4KzOFzUO7FuJoaRxrQTTxBSytU2uSkBrK+xIPkcOL2+VCnhg81V1gveAgw70K91zNaDBnSzSvNcuOyOgMZoqmf9dyaReb5LcIgVsXBL4itiEFbwWbNMnQYkTFj1W4QK9bFB6FxjRLbm71Zx5ghTKjYB4hx6vgLr0UqnU+pKJd772KL5BlvdjUZ7HJp+vREAg5z01vObecGHusm3vlElWUwq/HISWZdSTemJfZ0qMsqYkb8vGU9iv1Zc667YGgkDEGqi4VhuYmvlGxYc/UORu7d3Wep++X+uxjB2/aBvoPdouJq5PA93/ykT3ajkMpXXOs2EwP32sA+EtDXWN+hPyGTupfP6e92I1XGGIUqeJyH1nruLEKWE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(10070799003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Qkt2SmdkejRObGtLeWYzbW1aMGpGR1R0Q2VCMy9Ba2pFK1Q0bWhFR3hMSDRY?=
 =?utf-8?B?cFhUR0x5ZzZOZDR4N29ZUGh5MVk0bUlGMHVQdzRsdUZzRUpMRzJEcGJEVDRz?=
 =?utf-8?B?Rkhrd1BLOG83OGRyRHZMazhiU1lhNGdBcktuK3QrcmVpWk1vZzFSdEExWDJK?=
 =?utf-8?B?Mk92eVFKUnBxbzRqc3ZJSi9zdWVHU043UEQxdzVCODNqdmJNTWF3Mm9lT1NZ?=
 =?utf-8?B?Z3ZZemowdzJSTWdGb3VBNWcxMGF6YkpmMEkwNWdnWlA3bW0zdjFhczlJM3BL?=
 =?utf-8?B?cTFBV0hZZ3grOTRTRkN4YnR2YWRHKzFBZERha0RLb0tnUVRMYTQweXJxeEZj?=
 =?utf-8?B?U1pTdGVkd0pkRmd2MktvbkJvM1pYajM1V1hhWXVnQ0ZTTWJONEdPUUJjTEUr?=
 =?utf-8?B?L0VlUitBUEppRnRYRnVkY1NQQjF1R001Mzk5elZvLzd6ZjZ1YllLMUtuRGp6?=
 =?utf-8?B?VGVPaHlUcjNBMlY2NkFkY2RIVVZXNnlUQlR4MFVGZXBLT0Y0SUd5SDJiTXEx?=
 =?utf-8?B?ZlN1NnVKZDVWbFJpS2ZidVdxcXFIT3plREViSThGN2diVk9FenBsVlUzUjIy?=
 =?utf-8?B?QkdUYzlUN1lyUEZHN0czK3ptNURIVGtwRkxQcVgzNUxab2NIeGt4N1UxcVQw?=
 =?utf-8?B?ck5CV01NcjR3QVg2M2tOV2hCank5NHZGR0VOc2J0SDlRZnBiR3VkQjJSazR3?=
 =?utf-8?B?citJNERFbitqMldMK1l2SEdicW5BRVJJSlVsUlBmcHRTOWVRMnU4TnNtYWVs?=
 =?utf-8?B?dDM0TkVtVysybmpyek44dlg1N09YUEQ3UHJ4cUFiUU11R1NrbXFWblA5c0pP?=
 =?utf-8?B?OENVVkljS081OStoYThTZzMydzFMWEVhMmNOVVVtZmlvYnpqU3RYTFdNYk44?=
 =?utf-8?B?QkpxVW11ajc2MGdQRk8wMzJVUTA3aTE4ME5SRElnb2FRMTVkM0JQQk9Id0hH?=
 =?utf-8?B?VXBZU1NNcnVFS0NhK3lrWk5HaE1TSUVKT0J3TzR1L3ZwaXJjZm9hdjdxQWN1?=
 =?utf-8?B?MWlWNzFiVDVhcXhyMWEzM2pvQVVvS29CWW9xOVVkbTlTWFVIajdUSkZlN0Rx?=
 =?utf-8?B?RUc2Tkd3SmpPQXRTTzU2cWkwSCtVYVZ6VVR1Rit4RUJreWNjSVc2ZjVWbjB5?=
 =?utf-8?B?ejlSSzFHSTdpcGFhUEd4UW1vRklsdDV3UTlyK3BTSFpGakp0U1pZRks3U09l?=
 =?utf-8?B?TW1vZWsvaXNuVHJNMk5QQ29HSGFSdWlYSjdoYnRvc3ZyL1VxSmZEQ2djbDA5?=
 =?utf-8?B?UkxXR2Z2NmsrSFBmUVJJclFFYUtwOWpxMXNKMEYzU3Q1WkJNTlhGUWhvVk1k?=
 =?utf-8?B?bG1oQmNDUWs0K3crRXRUQ2srOFVnUVBudmRQYlB1VExpcTRSMlRDcmNyamFh?=
 =?utf-8?B?WDQ5V3IwMktKTVN2eXh6YTFNK3Y2WW9GL3drNmd2ZjE0VUxOL0tUTm9YMFBt?=
 =?utf-8?B?bVVKUXltTVNnTHkvN0pyVWJZMWZrbnJscG9yUFJrZFBPTUpFczhzOVoxZE5N?=
 =?utf-8?B?amE5d1hQK3ZBUlhDWDZPQzk2a3R4cHlGR05RZ2VxMUZUVHpZL2RNaEVFcVpn?=
 =?utf-8?B?MVQ4STdOZkFWbXg4czlXbmJ5RSsrdkZxLzFxcDZ6V2kwdVN1ZmNMMUtYTE9i?=
 =?utf-8?B?OUs2UjZuaUxBdUxaK2xCTkZiTTJrQ3NWeTRXZEhOREhaUEVYb2R4RmtkVGxB?=
 =?utf-8?B?TlJ3VExhd1JvR29USmZMVlpRUFZLaDdYWCtIS0IvNDhtcjBqWEhoV0d5Mk1i?=
 =?utf-8?B?emZvcWZlczIzeU9oTm92K3hNZzVlZ1JGM2tmdHdXK0xkODYxZ2lONXlOVXdM?=
 =?utf-8?B?SzUrdVYxR2lpMDVpdlpzNC9KVC9jK2lxdmp2WHJNeVEyd0c2UHFrSmxHQU5V?=
 =?utf-8?B?RG04bDhPdzd5K2JuTW95aW9ZZmxtNTk4c1hkQk9aYjI2eUs0Y29DUmtQWVVj?=
 =?utf-8?B?dXJjeTVTSHNXaEN4OFQ5SW1RRlVTR1l6NHZBMnBPV2EyaTNRbVMwcm85K1RI?=
 =?utf-8?B?SUhBWU42TzN5TVRrRU5paFZDYmFDejBLTGJiT0xaTURWRDZrMlpUSEdTbGox?=
 =?utf-8?B?dXQ5RlJReEpZeTNkSVFWWUszWjJEb2V6WERXSUZ4dHBQcE9QZElGNXgyTTJq?=
 =?utf-8?B?bGtIWDE5YUcwTm1SMFFFVEt6NlhZUVpRMWI0RFhna1lTNE85UVM4NUY4Z21Q?=
 =?utf-8?B?bmdYb05zdTJIUm44RHJlWVJTQStxQ0lMMG5MWUF0VXVqRkt6czdubGN4TTlH?=
 =?utf-8?B?bGkreWdwenpTcTMwZ0hnT3pRTHVFMHhwR24ybmh1RURjM21mSFBIV2JnQWxq?=
 =?utf-8?B?NmF0bmJBR1RNcGJYSnVnM3UzZGZDaVJEbExLY0FQTHhyU2FnSnNrWGVyUUQx?=
 =?utf-8?Q?BX5uFmnk/zXd9qurRbAjWreLXihTuN2aSzrxCwV4pEO1+?=
X-MS-Exchange-AntiSpam-MessageData-1: rKwv1he8owTJuPckEmQfpAjcFfYZwInb978=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b014b772-7031-4a36-5a31-08df5230ec32
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:03:38.5489
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HWlJ8C5YTGuQwBAp8QjzUza/rQFirSpqJspeqdEMWhRTH7/zFVmIb92ii5sRVlx9miBpaeh70dDL3IAaNsUoIUyXIo9ywQNq4QLfg3jd/JU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT5PR01MB555889

On Fri, Dec 04, 2026 at 06:26:48PM +0100, Peter Zijlstra wrote:
> On Thu, Dec 03, 2026 at 09:58:15AM -0500, Mathieu Desnoyers wrote:
>
>> +	for (tries = 0; tries < DL_DONOR_TRIES; tries++) {
>> +		pi_se = READ_ONCE(pi_task->dl.pi_se);
>> +		if (pi_se == dl_se->pi_se)
>> +			return;
>> +		if (pi_se == dl_se ||
>> +		    tryget_task_struct(container_of(pi_se, struct task_struct, dl)))
>> +			goto set;
>> +		/* Pairs with the ordering of refcount_dec_and_test(). */
>> +		smp_rmb();
>> +	}
>> +	WARN_ON_ONCE(1);
>
> *groan*, so it feels like this WARN is something that could be
> constructed to trigger, which would be bad.
>
> All this takes is for a high frequency pthread_cancel() or somesuch, no?
> Create a ton of high prio tasks, get them involved in a boost chain and
> cancel them.
>
> Or am I missing soemthing?

No, you are right. Correct writers can trigger it. Each failed
tryget_task_struct() is a donor that a writer replaced, and that then
exited. If enough donors join the chain and exit quickly, 8 reads in a
row can fail. A slow reader makes it easier, for example a preempted
vCPU.

The fallback itself is safe. The top waiter is blocked, so it cannot
exit. The boosted task then runs on the parameters of the top waiter.
They are not those of the head of the chain, but they come from a live
task.

The planned next version will drop the WARN_ON_ONCE() and keep the
bound of 8 reads. The comment and the changelog will describe the
fallback as a rare but normal path.

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
