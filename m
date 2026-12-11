Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001358;
	b=kqTd0ZgwA2o+uC7tpXxx2mXJcedl6QaZ2Ur4abkZZMeFByD3zbiLkOF0e5727PPriLlS
	 Hy6KkiB2Dr6w3qGrdiyt/1Flo561dpBn95KojGvlup2duS0VvpQLjLenQRtwIE9fy332Q
	 1BKo8XmlRl58cWg/sJSs/DAJ6FHxFk5VSNZyhoIgmc+zK5oi//71PSq618vnxliqqaQBH
	 L3SMU6kb1qOBOUVZbIU4YWO7i+R47kW3kpPKIE1nZ/jWOQEBCAH0BSMOBD+bLYYH9Q/qo
	 rBRFAsrIGYHCJ+mChan5qwdz4m22KnaPWgmhbmiai8bEyrztq58Ts+sLrT648PYDjwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001358;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=LgGusOgKnaUlhihiYsBfNkwVDM+CGuMMJTJZk4ehyek=;
	b=D0v6IPyH3W+/+L+xtLAdyxsIwmEShZH3Gnb2M1xiK947HJt+cpey0jPghqx1/eUDlLn9
	 yow4vLJegau/pwyGRNqCmgd2Gm/2MzIkrUjWPnCF+PyUR/1Z7HI1QfqGTY6BZXih2vt2U
	 uPNkzM/x3AL4ci1evxWDYPP+DkWDeJuS+lWti7WFjjNYQij/M/L9IyeToySnhsWvP7MTB
	 qExIS/TJ9NLgxdRnVGHjvf9IvJkcOAngKEFJHhsCQJWYnn5N3yMGUlFbsErFBhCSqo7iD
	 Q39YOEsUzhSqDdofh9B/NLdz1iuLfHy0EKEaM11VVYNO6X9LGiCbzm7+ffC3MyngQ6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=Kgs5v9Kv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.131
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11021131.outbound.protection.outlook.com [40.107.130.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DBA5606A31D;
	Fri, 11 Dec 2026 15:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DBA5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=Kgs5v9Kv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=usVQycIzGX0WD7C47EmTNNx/tbdMVHaxXqwwN+Oskli9mpc6fmfF4ZXPUWkLfWblGkwQ0UkX4/l22ZxwvvcHYv0gLfZp4DJQuiJdNsgdGqgl4KDfXBiNM0A0k34+Sd7NY6o+W17qkE2AGGx37pUyHi1FhbkMuM0CDfzCvJyDSy44cEglZKzaDEW02AjoKqxbI+Scj5uBZRRBGUL2L9MwAExmp1/Ys2H9K5wGy4wdh1jAfN7B5iVnN0cLpJBCCK3hyhknLICPxqnuCTsEzflPzlv6jxb8Aq4/T5JFjYAK8KXm6WGfeFo75YPZQoyOiLiAfPXJLjckYpkz6Fpp8Rgusw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LgGusOgKnaUlhihiYsBfNkwVDM+CGuMMJTJZk4ehyek=;
 b=rbE8nlT4VzT9HG8Yd9ovLwiOjr86yKZc18j3rNeT3CFFh3oKiUkKpqT59OR3zca9TYzHr+DyqMkrph+7jVhV64p41QIuhJZ3NFarB+UvxWmSTGsWUxwDuYiIfIRN7E+RGZQhWKkCj/ck9x3sl2W73jrhDkG/cwX/yxO6dHrwxQ6aYO76K9zhvzi2dlrW1vmVAfUTilk+0UMwMs5sxqHHfEt4AsqO2AoXZE11HnMLf/+ANqc8+x14zEewIBAVT3VzNHe3ohdxcsVM/Pzp0Wlkw7nTVcrlgikkDlY+UTeM8mKu1apw8d0gx6QsJfWdar0uBGNj/NfWsBRZE3Akhr2Gmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LgGusOgKnaUlhihiYsBfNkwVDM+CGuMMJTJZk4ehyek=;
 b=Kgs5v9Kva/Prm2V/agZPwoofMRFrMIHP/Daq8LS847YPExEhot6B+mzUvuYoYqvvDy8RwRZIwZEIUVXKr5oNeK7KfvXycpDoMDljPRLy1KBII8o3HOrsC3bOccNT+InRdk9uFJGJGFyv2iioWAC7jSdyFbr1STAdEYLxID3J5MkKbXzjLLbJKGJvZ56h+373Srayj9eoT8RLHiillrsSd6IxJKFPRzM8wEjH+2roBuqxZN6r5G6l7sa/6tX2tPzPzJ2BVA8Tqvf1VmNFgc32zZ8TfWrywr6Dptdat+LKNtEpALb5kwpZRILKfccUwq0HRuROju7AxS+6kMe7K+d9hQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from AS2PR08MB9075.eurprd08.prod.outlook.com (2603:10a6:20b:5ff::9)
 by VI0PR08MB11133.eurprd08.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 15:02:32 +0000
Received: from AS2PR08MB9075.eurprd08.prod.outlook.com
 ([fe80::3f57:9ced:7a37:1bd8]) by AS2PR08MB9075.eurprd08.prod.outlook.com
 ([fe80::3f57:9ced:7a37:1bd8%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 15:02:32 +0000
Message-ID: <fa18ad44-6ae3-41e3-ae1b-e7a5ce3d2200@virtuozzo.com>
Date: Fri, 11 Dec 2026 16:02:31 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] mm/shrinker: keep the per-memcg shrinker units in
 an xarray
To: Muchun Song <muchun.song@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Dave Chinner <david@fromorbit.com>, Qi Zheng <qi.zheng@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Harry Yoo <harry@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org
References: <20261103-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v2-0-cf9b836859c5@virtuozzo.com>
 <20261103-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v2-1-cf9b836859c5@virtuozzo.com>
 <D626E659-FAC1-4D55-AAD2-11AA9BB5EE4A@linux.dev>
Content-Language: en-US, ru, sr
From: Konstantin Khorenko <khorenko@virtuozzo.com>
In-Reply-To: <D626E659-FAC1-4D55-AAD2-11AA9BB5EE4A@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AM9P193CA0023.EURP193.PROD.OUTLOOK.COM
 (2603:10a6:20b:21e::28) To AS2PR08MB9075.eurprd08.prod.outlook.com
 (2603:10a6:20b:5ff::9)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS2PR08MB9075:EE_|VI0PR08MB11133:EE_
X-MS-PublicTrafficType: Email
client-request-id: ef02586e-ea2f-432e-a09f-6785d913a507
request-id: 30e1d44b-5768-4740-2d60-08df5797c87a
X-MS-Office365-Filtering-Correlation-Id: 30e1d44b-5768-4740-2d60-08df5797c87a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|4143699003|261021121427099003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	jj832hiG7X+oe16f6cbZOQI/A9nJsMI8VQ1EDzDhUJD2oIGMM03nppeQu/5xLtMGlEqoD69lxoYmkEwQ1CNoz7SKmc35t50/oPnN2cBs0QSjprFp8HcjJm37d0rpBEoU9i2og7KAW44ocKqljvRSj12nLN8rCFWLKvoOpr/z5bvU1kvZXqLMSZH9pro5e+f4O44PzTTHFoUdLxk5X2DeuOPAwQ79nmdITobr9FP/5qzP8pJ8B+j72+2/bflj4MescFPS25LuQbfYniKW5JspkPRX36MTciAPVEgiF27uQ/jnx3EYdPBGfyOZGV16epckG8vUHKHoHxJ9mZEJz9O3FsMo59xSrrGxZh/6oFDu0JX/HQCNZb5IOJenpvarPIPo0kL4B8xZh74K89QMtU9+HutVIULCwsveW/hweawSWXMUYN4rsrRz2wquhnedWQ0GxcZmL6oEoIttEGw6Swp0XpTZqrvigrZHBoHRm6Pe63oHDiDw0EZb1xjJy/AkBLleE0pIFIkD3uip7bhVcz2ZcgNhj8O+kM6p/3hBYTrgZr1QgDn2ULEk8F5nj6zXFZi/9ihl+cvUBhborMax+6Y4/L5TTQHoFv1T/QcEfyKZTHWovmAGA7kWwWdnC23SgKz9
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(4143699003)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Z2EralQrVWtPZUNoN2I1TkdDZUZzblA3TXVZSlhCZkN0UDNDWTJhcnhjSnU1?=
 =?utf-8?B?Q0RpcEc4SkxRVjZEQmhkSmpLZWhNaDcyTTQ1TXhYUUo0MWlJYW55cFJkM0Jm?=
 =?utf-8?B?V0dGdnpsYW96aEM2TWNOQlZFUmlvbm5ObUxwYjc1NktLVFMwMUdrKzRBV2Yw?=
 =?utf-8?B?QldLOTBSaVVnSS9hc1ZkVjRXalZDNDFtVC9mR3NheEpNejU3SUxiRjlkcTYr?=
 =?utf-8?B?dEYxMGM0WlRaNFhEeWtCenBvcHhDaTZuZHRzTXlGRHVxK3JtdVo1N1JPMTR3?=
 =?utf-8?B?YndjdDZzTTNCMG5hd2RvdHQ2MXdRcXB4bXBpZjlNQ0lUWVBpN0M4MTRTZ2gr?=
 =?utf-8?B?WFRSdmxXUndCbDRiSGozbCtYY2J4enN1MFhtbk9YeU5wbE1ST3RJb1doS1Q2?=
 =?utf-8?B?bFZRN3FsZEwyRjZ3YXIrWmNYb3VwN0xHaGh1UGdZbmpBV3h2QzlMQXFnSzVL?=
 =?utf-8?B?ZE1hT1ljcGdYNVZTSng1Y3U0dGdiRzVEb3MxZ3o5Zm5RTk1zSjNkTGx5NU1p?=
 =?utf-8?B?RkRYUXNidUpXL3pqSm04ektNUWZlbGxhUEZXMGFiVGdRdWRkT1p0L1I5YXNH?=
 =?utf-8?B?Y1EyL25QcFREU0s5M1BzNXUzQ1ZIOUMzcE4vSjJSenlmbnJEMGhvekRtU3NL?=
 =?utf-8?B?SFc0cE40UjgrQ2xXMXUxUlBieHZ0TXB1ZVFhOFNKSGFnY3puZzR0Si9IZlpI?=
 =?utf-8?B?aU1YOStNaHVpOHJSWGJSdHJuZVM5YXNUOFloWWY1NXUyVGdOaXRoVzA0N3By?=
 =?utf-8?B?L3JNZjQrMytQaGNRNXFlRnM3eUo5U2lKQzQzdUx4Y0s2NWdGU3J2TWpsdUw5?=
 =?utf-8?B?MkNobDZRdk5jN1ExN2FBTDdKMWl1UnpBTkJwaVJhdDJjeXhGVkEwNFJGaGV0?=
 =?utf-8?B?WkoxSFhvdG1mdUxCM1NaME9EOTQ3TVZlTXI1cVJSR1lDaDZteEVYSFRrTW5H?=
 =?utf-8?B?aHQvLzJMRm1pQU9pMW9sSW9xbjVvTnlDMlhDUHgydGpSdGhEUXppUERuYzd3?=
 =?utf-8?B?TjlJRHI3Tm1tSC9aN242ak50QSs2bzVnNFl3Rkh0Wlc2MXAvRVJLQStXMXhj?=
 =?utf-8?B?Z0lDN0xneHp5M3JvNS9QZnVxNDhjMSs5a2YzTVpqWkZBVFIzSEp4b1JqYkZP?=
 =?utf-8?B?NHI3WDhRK1N1RnJEbklZQXJvVHVTbDFKMXJpa05jWWFhSjVFM04vWjh0Y0U5?=
 =?utf-8?B?SFZnd25iZEk3YXFMVGwrUlBxUzllQ09waTF4R2pjZkRKTG5rVEFjNkdWeDFW?=
 =?utf-8?B?eHUyOHg3aFpZSVpiV2w1VXNuQzZSYm5xdTJOMlg1Q1RibldrVUVaREpVS1dI?=
 =?utf-8?B?UG44THFlVHZZelVURVYvenFMOFZIM0dLejF4UndMdExyb3lxU2xmOVdaeDN0?=
 =?utf-8?B?bEpRbHBranBlOGNSZTc2UmpIN3ZpcGI0VWVtRDZJYlRBRGxrSkRWeFF5TUpT?=
 =?utf-8?B?OWE2MVVlOFNaV3krQi9xdURwRXo1QmtteHVXN0g4ZzJpalkwVWRPL1B2UTNr?=
 =?utf-8?B?TXlqenQxUFNxdVFPOEtFaDhHV2krQjRxL2lvd21XL0ltNjZYRE9lMmtSK1l0?=
 =?utf-8?B?VFdXUTZPTWJrdk5kb2ZvSFJWWldUNTlDckRKM2pRelIrYmZMRHZvK1VUNkQ3?=
 =?utf-8?B?TW5QamxHNkYwak94MUVRaFd2YWVWVFJpL1NEaWsvV1Urd2lkSkJ3eFQyYXpG?=
 =?utf-8?B?TGVkN21OOCtVMjAzTDNqMjdsREpKSjl5cXhZN3p0OHRrQ2dMdW0vbXRrS3ZL?=
 =?utf-8?B?VjA0VFFSRjJNY3pQbzY4ZnEzREs1M0EzT2NxRDZtQkVnMm5vSTRmaFlsTytL?=
 =?utf-8?B?Tmh6WkR6M0NLeVRVckltNTJyMTRQcllENmZhR2QrMjdkYk95dVEySTVuZWpV?=
 =?utf-8?B?V1orNUh2WDEwNjhhVy9mWVFmbVhVMHZLZXJHSXZJR0ROMko5bnVnS3EvREVw?=
 =?utf-8?B?aS9yRUQvS0xKRVEyVmJsaEU0Q3ZxTzM2NXUydVc1MHY4Y3c2d0VoZnhhQlpl?=
 =?utf-8?B?Q29YNm1jeEkvRjNIcEJlaU5Ec2RvdFE2VURYUTR3ZjVXeEhDZFdHUnJJL1Rm?=
 =?utf-8?B?RkJrSm9yZlRyRDVndHhYemU2RmI1WTJTOFY2WHBNT1lNSXZrTkhxYWdQemVx?=
 =?utf-8?B?M3VBRDZlRjdWRTcxay9mdjJ2WGFBZFZXYW4welpJMkFUVmd4UGpIMkViN0VZ?=
 =?utf-8?B?YWg5Qy9FU1BVVmthR3MzeHFYcmZQdG1Rekt3R2pIOStFTko3N3M0NjRqNFg5?=
 =?utf-8?B?QzZoRGdoUlZ2a2lmb1NITzcrc1BqTUFjam1STmIyUnYwZWFRczZnOWpZdS9H?=
 =?utf-8?B?RXR2cVI5RkdwamtJWW9jeE52eEVscnoxTTc2ZWFJeHhvc045a2wrQT09?=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 30e1d44b-5768-4740-2d60-08df5797c87a
X-MS-Exchange-CrossTenant-AuthSource: AS2PR08MB9075.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:02:32.6149
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lQ3QUJ8E74hZ4URUjAgoqfqDzxFPDpwNrS6P5kM/yPYznA/tlcIwsqQuA636RsIr7iylPMm29Eyx6ORlpzqAfQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR08MB11133

Hi Muchun,

Thanks for the review. v3 addresses all of it:
https://lore.kernel.org/r/20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com

- struct shrinker_info_unit and SHRINKER_UNIT_BITS move to
  mm/shrinker.c in a patch of their own, 3/4.
- shrinker_unit_get() is now shrinker_unit_lookup().
- shrinker_unit_install() no longer handles -EBUSY. Every writer in
  patch 1 holds shrinker_mutex, so only -ENOMEM from xa_insert() is
  left. Patch 2 installs from list_lru without shrinker_mutex and
  checks the slot under the xarray lock instead.
- The locals moved into the loops that use them, also in
  memcg_shrinker_unit_alloc() of patch 2.
- Both comments in shrink_slab_memcg() are gone.

v3 is rebased on mm-new. The cover letter lists the other changes.

Cheers,
Konstantin
