Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.81
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797428958;
	b=fZUmwfEoVux/sM10/3Tjhmu1yCLCBYZ5YXske47jSnh9Ey6PQgWys0ZtQQQzNkD4uHtu
	 Cwo/9JElcQo6qOfW52gC85krDQHOPgkjQlsZVeX7zoblkD84v7mTIrvwy8KrhvlCUHmpN
	 E6NhHpfE7fKICKSXFAqm7O1GfBSiXTHXsbN1L+wRSaj+LxPnT81CijEQeIxKlaGWatmiS
	 AM+t2wkxbOffEuD3dT09t97LhEgrTx0hS2ED8XRwQPerfzeQWdo91rp+6qXFNR8KQCi/G
	 iCe9unLewPkMxk6JsCbyr4Cq9Vt1lkqDSGP3cORWY/x+2Qtw6S5NdUGRJaV31SXw6Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428958;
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
	bh=nM2Xm8upDe6QtwbR+dksem853rfFkNDv72WaRSQ7G4o=;
	b=L7D0dOVWmUi66b+fbSp//ZGuDZNzQQBgGaKzj/UJ8DN3Jm7pJVLK2Wdma5jtFDpWApQQ
	 +C2Zb2i/waTlHAyc/hfVjcSEJJgCDhEDTJmaPMzbJpoWYx08g7zC8wC70lBiB/M87ZQZ+
	 bBdJBTjImLb4w9Y6tfrpcQ0cp/SWVSyqospTTN38+hsZofnR3swwqJRWXlF6fJFJ6capB
	 gOe+8kTUER7tLNLwgCHsNJmg5NL3qQeNMESbC9/LJyy0oaTl4926aVKm645pJa+5CeUKF
	 2XC3RBETfwwMr9irv7pIbgJH7uh8j2Zer5jSpoE882z4njykXhBbmytxnTnnFMyJ6sQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=C3KGitrv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.81
Received: from YQZPR01CU011.outbound.protection.outlook.com (mail-canadaeastazon11020081.outbound.protection.outlook.com [52.101.191.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF26606A31D;
	Wed, 16 Dec 2026 13:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABF26606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=C3KGitrv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JjMdz4jhA6mSbqwcFUuJqLjc58AY/VnYvWR/6CUaAZHXNQjujBaPv93EVbsam5uL0Z5E72O0nM/8kTfQyYWAfma8tw/xoNny2pZdf/B3rtLkEiakwqNfuXf1D32QMXzZGgYcunaMqqAzW5/nvFXWm/+FTEYW92wz94auv45yrRy8D1RVTGwni9j1hnrP/VxvKN3cAkVtXTeOmzCxbksYNaBnwl64cLa+htN9wS8VwyLi2M7INgT01Ne7mg4oDl87cvoWMZTa7WhutVAi5MQUuZAjoInKmfFHEBocWml7JTxef25/eTG3H2XThcAXHovB2BKAjgsC2z7AOHK11Y9uNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nM2Xm8upDe6QtwbR+dksem853rfFkNDv72WaRSQ7G4o=;
 b=a9wA7any816YHmTmMLSy7f9x30RCja0LeGhO9Y1MufNFW/bceO5HfhGy2Na7ZNUAP9f0u6AmD18RhV+YmzkidyvxoKP0w8+pRimpMCurQGsrj7fWQBhwP5Igyy0lAurgX5vBwHf2LAQG85FBcQTrB+DcyyFyXherA7VHV8DT9njZlgiw/v7MHAIbtSS0SVpi3rqua0wX6GFakjsFaWhUX2G7Uc9jdHKcAzZej3Y0hYXI5HJneoMfigvUl8EC5v9Rc+o5WHzuktPvZdwc57bSajyfatqcHc0OQo0aN+CdU/gmU8nPxAZNYX8CmzectunZjFg0e+kTNB+LufN6ejOGBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nM2Xm8upDe6QtwbR+dksem853rfFkNDv72WaRSQ7G4o=;
 b=C3KGitrvdOWWb+RAIFqe5ZFUahisdforfqFS7u6HqFTFKxCAsk4XY8cgrzYwKqaR7d0BhsFuKCEuu6p4Uiry/Awt9DDSA/FhbFTOxB3x6ehGTiTGAR14uxeLpusoPoyfID5tqRKi1gKwEnbVHZ2pHGJEXrRUEOut5t+anhBXsre3HTSBowMfPi3GCN7esg4XQ2wxIFO9Pw15iIN1R+LzMMDs0O3DDAn3YJkxZWJ8R5Fi2MDvoGBoXoEMt4LwydiLHqzkakXbCDw5LTrZRd5pwucEVmertAuu+7b5xPHrNxBdRyfRdqCEmpz1JhLL2Ts51TEkn8/Nm2ootVamlTDhuQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YQ1PR01MB884671.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c00:106::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 13:49:13 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0709.009; Wed, 16 Dec 2026
 13:49:13 +0000
Message-ID: <98dc3d7f-9dd3-4c31-8ce3-a83a971f833e@efficios.com>
Date: Wed, 16 Dec 2026 08:48:52 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 02/58] sched/deadline: Hold a reference on the
 deadline donor of a boosted task
To: Juri Lelli <juri.lelli@redhat.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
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
 linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <bc7a9cfb2d6661aac7873435e2377f0f8096603c.1797258820.git.mathieu.desnoyers@efficios.com>
 <ayFRhPKS_LTS0dRm@jlelli-thinkpadt14gen4.remote.csb>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <ayFRhPKS_LTS0dRm@jlelli-thinkpadt14gen4.remote.csb>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0198.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:ad::22) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YQ1PR01MB884671:EE_
X-MS-Office365-Filtering-Correlation-Id: 4460f072-1966-4a97-5e95-08df5b7b5301
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|7416014|366016|22082099003|18002099003|10067099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	roxjkJLQPIgPd7PQ4CLiskMezvXkpIZvMJaoGANSy3kucRRrvBIO9NXTtItYOo16dfUTD8sxJiCsRnjytgHd8j9e4aTTYFCaVJT1eWbiH4OOc1wj0TKDtu0ceGdD3pNxy/Dxm2zA75xowPUAvP8g89Im4hyEO2cAYGx2GU1QwgtfNs4R4ux9umZ9C2LPpj6dw8id2vx9oVoqnr7tf5pNTcnxsdMiTMjKMDUIWnzee2eb6fgO0mv7lmPyRdOlcpFFIWJ7rs8KZUh7abLETI4xRBetYQTHdejxIRfp9ZGPdchLy+Z5hX/9OS4b6oFneV6sCfQ+TL15CyxJ3l/7UfnNCO6eiQTvhHWAU8XCgFSCy+QXMYLKFIXwqrH3LOTOqKDyzGC9JmYdHg6HrRlNGaU5YyaKAP26HdTEpqgbS8OFaG8Up+2m75fsdDEqfPunbE+1LBIOzHtGaKbAxf+a02NjuAJdpMeG9xmYucUhZQAnskM0zXdNAyMCNATKGmeD1dtk5cIuMLlBJ85Kb5MZOFapOgPYK/ebHIPZo94FNI7wquyoXEhEhZH3EqrzAXSCQ6pvgDZguLUYzMz/u0KxJcoENcvPnrW3vCnCwrlDRDPTjk4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(22082099003)(18002099003)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dE9NMkR6dWx0RTJPaHlyeE53RENFcWVsTlFXRjVOQ0lWd3IrVHRaUWZaZm5z?=
 =?utf-8?B?MXVNNmZPS0wza2ZtZnh0RG96em93a1pobEdISGpFNzdnWXZvQmRkdGJuVmRs?=
 =?utf-8?B?OU1zWENJcyt0dGQxMlpvSVpMazQrVkxFbDdHNlI5Snl0d1hITWFJUkVjeDFH?=
 =?utf-8?B?TmYrZkplMGRzNTNlUVovQi9YSjQrTklIL0k1cWlJalpkY29zb2NzSE96UFYw?=
 =?utf-8?B?RjNBQW1UNGgydkFyK2VmOEF5ZlNaanNwNTlIZkh6L05qQTNPejFuM1l5MlhO?=
 =?utf-8?B?bUcvalJ5WTZXMmU1amZYNkpkaWxFUTBzWjNsYXRLR3N4ZFVaMDN1aTcwTGdi?=
 =?utf-8?B?Y3hGZXhvQXZ3T2d4QTZBYjcyUUlIekJ1Wmh0aUIzOW5xckJFcEpQdlpzUUpy?=
 =?utf-8?B?Ukx2NlFVVG1CSk4vdk0vaW50eWlCTXNkcXdyOTM5bDVVYnZ6eDhwUm9qRGNR?=
 =?utf-8?B?di83WFBzcE9oYktLYTNDZ05nOWVkTmNqZ001MFdjMVBtZzRnMlB0eFpJQTBp?=
 =?utf-8?B?bnlwTE5QVXVFU2RYaDBCalpicUFEbTBvb3pyZGwxSEJENFZ6ZXFPTDZSUVVS?=
 =?utf-8?B?VHRsM3FISGpqd0cxOXZsQXRHeU8wRE8xRXhOZHFJZWlFZ2NydlFkQldndVZ1?=
 =?utf-8?B?dnQ3dU51MVB2ZkFwTk9hdFVDYWpRK0VTeFhUWXRMK0VHQzNJMVlpci9Rb3h6?=
 =?utf-8?B?ZTJiQzI5dVJHSEN4cG9UMG0vemcrSGJSTVQ5b0hEUnMyeWVWZW0vTlFrZ0pU?=
 =?utf-8?B?WHNqd0lCOXhjSVFoNWVkQW9hOTFzdEs5cjI3RXRUV2l2WDhTdk9ZT0N2cHln?=
 =?utf-8?B?ZGJvUHRCK0NJaTViM1Rkc2hhQU1mbG1ZQlBVeWJtMEVUODNWLzkzY3RrYTZv?=
 =?utf-8?B?ZFRobkpoeGtQczYwbGJmWkRDYkpPT3RCQXMvMnl5ZXJOUjB0WnpLczZjOXdT?=
 =?utf-8?B?Y0M1OFlHYklFakFJckEwWmxkbWFFbzE4d3RyS2czU29OYXJHcy95bEdYaHNx?=
 =?utf-8?B?RnJ1UVFoMXFrUmN4YkVZNVFTZVR2QlVNVlhPSEpwUHFjOEpCcGdMYmZRRHVr?=
 =?utf-8?B?OU5Ld3oxTXR1TWNjVytMMXFBYlB6UDZEQXIxQ1d1Zm9ST3ByeWZ2NXhUNE5B?=
 =?utf-8?B?bndUVmdhdG9GM3UvVEo5bCtqUklsZ2tLSER0K21wcTNZb3VHSFRFRjdKNVRV?=
 =?utf-8?B?U3VIeTZuNXgwczRRSnBHbmt0aVlwYklFeU9sU1ozOER3RDlDRjBFRENqelhq?=
 =?utf-8?B?UGJ2VHE5aHpSY1hOclN4bTkwWURKdWlzaS9uS0FxVjYwak9UMVdXSkVXWkxa?=
 =?utf-8?B?N1BIeWowSTQ1N3VFMzNPc3ovRUNKSUhQOExTbktEUlF2KzI4cTNrWGYyUldj?=
 =?utf-8?B?ekp0NXdGb2sxZEFnanFlVDNXc3BhZmhGT243VHZONkJPM2syMm1jQjRQbzFq?=
 =?utf-8?B?amNML29tOUhnUVordm9MbmhreDBRUXlPdlZmY2J6RWhnajhnU2VUdFEyWUgr?=
 =?utf-8?B?VWlVZUdYWFVNdnVKTHB0ekpyZkNhQkVCbTI1OENZeEsyNWUwZHB0UnM5cmkw?=
 =?utf-8?B?R1Exb1dLSHNYdjRtVE5FeW5jTzVSYnE0Z0M5dU9NeTVKSDVBVklEY3BjWG9q?=
 =?utf-8?B?VDVLeTZTRmZiZ2RKVEN4MUJ4aTFMMlJUNmNIOEgzL004b0dYUHBVc295SGIz?=
 =?utf-8?B?bGJhanZXM05kMEdyWm5YbEQ4TDlOTUJpVDh5NmFBSUExM3JsRnR1SDhjU2No?=
 =?utf-8?B?TnhjSGdUb3pKWEZxZjhVZEZXb1VpcTM4VG9RZSt5WTJuaExxd04vWm5uSXNN?=
 =?utf-8?B?NjlwR2h3eU16M1ozZ2dENzVVaWdGZnd5aEUvcyt6UytSVXZVZU5uWVNhNUh2?=
 =?utf-8?B?UitGV1NPbEpaeU5PQXc3ZW1YeWdzbE9Pbi9vRm9DVUJVOXZ5d3pLREpIeDZ1?=
 =?utf-8?B?dUFBcXdBaDBud0RXTUlXRFg5K0RyaFZBQnNDZ25qQVZTQVdBdU5iemROa2Jt?=
 =?utf-8?B?UTdYM25ZcDFxeWV1ZU1yMlVIOHVwTFJrRTdMQVpDTmRmNlZjK0NVSC9sOW0y?=
 =?utf-8?B?RlRGUkcyTDA2cFltU1JnejRHRW5zQ21lWW9vS2VTUGRWRCsxZ3VMSnlDV2hp?=
 =?utf-8?B?Y3hhZkM1dnhVcmdjZllqMzJvZFhwd2RoTW0wWFNVbXJjbGVXTjdtUG1OQ0hL?=
 =?utf-8?B?ODdEbG5MZjRCbVhQaEtGeWhvUkZjek1aQ05YZVRndjFYcWVZZ2laU0p6c3Z2?=
 =?utf-8?B?WmFOQ2l2a0ZwRE1sR3ppM1N2ZWtTR0NUNTdvOWlEaTFEVmt4Rk1adXQzZVcz?=
 =?utf-8?B?djc1UzNXdTdDeU9PNWl3U2NxM2dlQVRyTGtEekkxZnRLL0ZXRjFUbE03Y3Jp?=
 =?utf-8?Q?hhBypeA+weBUt9Yo=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4460f072-1966-4a97-5e95-08df5b7b5301
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 13:48:54.3233
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jcHaLfPymdPfMTPoIjlerOtBZoQ8KSN+thEmbgXpZdv0rn7BATPQNKuD7MGH0pyccEYU/nr+kUBfhJlmiuyhVQPZ6ikFvFa8SIz6BGwEvr8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YQ1PR01MB884671

Hi Juri,

> Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks! Besides your comment above dl_set_donor(), the message of this
patch will change in two places in v17. Could you tell me if your tag
still holds?

1. Patch 1 is now your version, so its title changes. The message
   names it in two places:

  "rtmutex: Do not stop the chain walk early at a deadline task"

2. The message will state one more limit, found by reading:

  By reading, dl_set_donor() leaves a non-deadline task with no donor
  when the donor of its top waiter is the task itself. The task then
  does not run until a chain walk reaches it. tip has the same outcome:
  rt_mutex_setprio() copies pi_task->dl.pi_se.

The code is as in v16.

Thanks,

Mathieu


-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
