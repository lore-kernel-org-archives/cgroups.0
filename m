Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.89
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796976596;
	b=h5+VCOXXQoThJN3QYX4N8X11Lf81ah5RaERKUJKnUv/s1PiyNJvzqLreNtJS+t4lSXPJ
	 KGXrj2QUdtQKDaf+jR4qikZZjX0umvDaxpWD1Vbc32ub0yRv5TaEW+EIRVNHxYKQ+PR7v
	 KEukepZn1zntNrPyIbWxYniQJAvavuFZL+Sqq7HzNOp2VLKts+Is0BbWZl9MKStM8xzu5
	 cuh3TY+O5wO8tzVNGz6wSu595sW4jtiVMXqS2L+UYuYSo9QmGpU6MrzH7SwBYQ4Ifn9Es
	 NGHgpV4S3UoMzX5eqZYCj+VtX/vRCaatjh9b8Z/VVMKWdTrHbHZddx0CoCpold4evRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976596;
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
	bh=H1fnRqk4Pg2kZBUo9Ol9xz7LZ+37n0lHwYrbg3Ei9RM=;
	b=DPMqHrxq87A5DDr46tqMgqI1pdZpJzOK6KF4/9ReweM3MyoH3MxN3x80QY4LwmsEtFaU
	 NlWFg7wg+96/cvz0/dsjTpOy+ooQsZDEFk9VU9nQmrb8icnYX2TDj30NlKjW/VQlOygrH
	 wFkp5YipRy+8Iwj3WGwLJ6EPb4qBuV/CYKo7eKgtqV8jUVUnF99O9zp6kDL3CKC3Nm/HN
	 KmN6+ljaQD4kDiscubl3nH5TH8Nnubrq9/BSnV+xBGfvucNZ2uE8pD3xelaUWxH4Ws6BP
	 ESPYQfuF/hBeMDOJ/G58Dv1iUMQ0mGGVt5Z0N3zT+bs5dAPnq+nm/zvS8+BDbRDM9dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=aKDBqka4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.89
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11023089.outbound.protection.outlook.com [52.101.72.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 181AE606A31A;
	Fri, 11 Dec 2026 08:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 181AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=aKDBqka4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mAbCvCsd2d9rcofz+qi7OGMxJ3Ri+wOjIEhd/72BaeQ2SbSMYFw42utNHh5FNP8NFXItBu0UYyQjBpaXKopkE67cq5Ya1Ugs5Z4MeLbktUQIC+GgAF8KnyTdBlELaAvpwMZzFkhruJsa4eaHX6nu0GqL2o5y3Z4wjb0tJDQjaIRvChNhSH5kCBvT6qid9i9lJi8WqY6Q6J0dqFvBbQD1czjpa+PS4pVGCn1aFY5jlcFR9XPU8jEBafgp+alPxkq4COMCol/jgLcVR5ZdcDE0BtgaKRg/fffdmOh+oi4+ESS4J7lr7lNPBnL3tMCOY7VBgEAb2d48XSHQDaypQ9bAvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H1fnRqk4Pg2kZBUo9Ol9xz7LZ+37n0lHwYrbg3Ei9RM=;
 b=u6vRNO3w/pDhIFnupHMohOVyFZ7/dA8MtQAsJK5LGpzAkDO2VNNlCCGizEm50a70eoaxw8WNzwTFwiJRqkIAdvp7UfU+FUR1WTpbFolGOQ8LJndaEKgAn/z6LIfvSAkI49VI3cIYDPahk7k1cRevcizzYdNyT+RbnRHS/wZjivHTso+h9/7RIEwVxn004q9+3h40A8DYIC8r04Pmphd+vgtajPHNyb+hFdz0ppcJXqOw5kELXwcCiBlzjCDgAXrVj++xEijrX/bwkyxQbSb8Q9E0k18KVoUgqp8gtO9wEzEJYjtVuVop5ViM5G+J0kLOChmQWENEMymLcpexq+mMiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H1fnRqk4Pg2kZBUo9Ol9xz7LZ+37n0lHwYrbg3Ei9RM=;
 b=aKDBqka4Nsn5oKzPmSbtHACVMTvM+zwK5orYKVmgbwNn2as4pDmgLyLbgYBArXz1L4URuUQ9m0vh0wjVBaaKZUFRKrGC/hkwRgSx3WEbhisII7Nvy5ilc91U14X79SDdVVF8xXvkX4T/S1rwc2C8fdKO78S/d16nX2r/JK8NX9uGt62ghyowL+kWyw1yejPTNN28nle+o9eUa+IxWKAFYI6hpy5W+Y/jZa2athtL71noksOEgrR4qtMieMB+0V8iavUYrPsreTFGgmrBvmP9WdoK+bErBJcmVsy+ptURxD8UgACFF5qfMYFugK7gjnRWpIrilgkr8lBNWvRz8m4QPQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from AS2PR08MB9075.eurprd08.prod.outlook.com (2603:10a6:20b:5ff::9)
 by DBBPR08MB10794.eurprd08.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 08:09:52 +0000
Received: from AS2PR08MB9075.eurprd08.prod.outlook.com
 ([fe80::3f57:9ced:7a37:1bd8]) by AS2PR08MB9075.eurprd08.prod.outlook.com
 ([fe80::3f57:9ced:7a37:1bd8%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 08:09:52 +0000
Message-ID: <c63035a4-e099-4155-b248-644b0be4e092@virtuozzo.com>
Date: Fri, 11 Dec 2026 09:09:49 +0100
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
 <299DF8E1-3DA7-460B-A6BF-0A227919B88A@linux.dev>
Content-Language: en-US, ru, sr
From: Konstantin Khorenko <khorenko@virtuozzo.com>
In-Reply-To: <299DF8E1-3DA7-460B-A6BF-0A227919B88A@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1PR0902CA0025.eurprd09.prod.outlook.com
 (2603:10a6:802:1::14) To AS2PR08MB9075.eurprd08.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AS2PR08MB9075:EE_|DBBPR08MB10794:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3af9b7d8-a40c-4008-9e43-2bbdbd0fd9b0
request-id: 227022ea-a96f-4ea4-f6f2-08df575e221f
X-MS-Office365-Filtering-Correlation-Id: 227022ea-a96f-4ea4-f6f2-08df575e221f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|4143699003|56012099006|5023799004|22082099003|18002099003|10067099003|261021123027099003|261102123227099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	Xm/z9JHIX+p6UgqLripMBuU2JdNxDq635pBjVB85ykn7BbEaNzvmSRh0pjgrMHRHOndUHuvnSvLWtvB2JRvThdEQHlUaHbrdjjC3QYcd4zEIXlUGQE7QMx7eJfOH/dAFwR1Vwa6YuOdOksXcklWECfhr3QdkhUMxVtm17euiBZXe49vU2+h4rVH8IhmlR9mj95HBrYVPpBVAcfO4Znek+NovqN2QdNiHR3MV/V6ip0aiDdHPnIJillh2sjSGpc2dQEjdXzlGXKdBkPVPd15K4OOTZmpWaZ5mEV2m6LEjqq9k0rer/4/QJbPf6OwQ1sx1y+9k1ePi8GG3siA7TBandZ5quQ1QflkiG/b5W16keFBrUilE2jKenar0rZDTbYOeOx1uNGkBPzpu+PRgt7w4XGLit9UuowVuTohnkgT+pD/u8cM7M4ndfcS6gVAx25ZmulZ/VlH4Qn/aYp/idHhEj3XPQlovdBBXmwRbWFDAS/bdsutEplmyjiyz3Z3Q3L6mQeJ1Qugpj20t306X5YH8p/zTNUa3Hy9PeXqKPHQPRH38cPnMH2PwA3QvTPu3KvCyNaRSpQAIXwRN4+cQPy3WTIIyGolowTSpGm+VstDpUgVcvQ9sQrgkdtQPWLv5fkGJiY8g+juuCceGHJZrei+sgCxYyyU4YIGktH4gIw3jhs8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(4143699003)(56012099006)(5023799004)(22082099003)(18002099003)(10067099003)(261021123027099003)(261102123227099003)(261026121527099003)(261021121427099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZjNkK0I0cngydW12dG9QOGFOeUNLMk51TmR1c3h2N3NsY0NqZW5sVUR0cFEz?=
 =?utf-8?B?eUtvUTIvbVF0N29mSWg2WjhyUDBNeWdSTWYxL0pQSkVScjc1WldHS1RzUEFk?=
 =?utf-8?B?czJtcHYxZXpxVytmd084QWprekZ2NWg4YS9RTGxtaTNMcnROZVRLUTRIV3J5?=
 =?utf-8?B?SnpwYnJKS2NxY05uUmR5bTZhMHFIZHlOZHVNQ09ER1YxTlVkaXNhRmlEVVpl?=
 =?utf-8?B?UVMvYVJhMXBwcHVYRitINXdxWUZ0cDhXQ3VvOXJic25Od2VSSXdTNW1XMlBx?=
 =?utf-8?B?QlcwZldGU3o5M1NjK21QM1dKOGFVTXVtVEFVb1VYQUsxdWVFL2JKcmR2Y0JC?=
 =?utf-8?B?cGRsOEFYZmgvOExxUmFER2x5RjBwdG1RMjM3cEx1UkYvK3RSeTdYZkpiVk9N?=
 =?utf-8?B?bmV3bmlZNUc1Ni9qZXM2VjUwOHVaemgyTGJnbjFqWitxMGxuN0R2SVVpTzBD?=
 =?utf-8?B?MkRGMUVjK2d5ZXl1SGQ3Nm44TjhWaEoycVdYVTU3OUw5eFFHc2N1NEZZdnV2?=
 =?utf-8?B?bEpmUXZJdUNzZk5ySkMxU2dlTVJVQ1gycW9xb2pEclJQeW5mWk9VeDR1T0NZ?=
 =?utf-8?B?czBHWFdCVW9LRVhFK3R4VTN5ckg1cEhzWXBqVWtFTjRvNEFqOHlQSSt1Q2ZF?=
 =?utf-8?B?OGxaWFYyNkRRUmtjdnhwZCs2OTl1MGlBQWRmOWtXa2ptL1lxOEpJVUVEMTA2?=
 =?utf-8?B?eFo5M2ZxZHBWVHpDck4rUUdQL1FDY0Yrd3RXV3ZYQ0Era01VeE8yQlZOWEkx?=
 =?utf-8?B?T2FrVStCbHgwc1hpcGtiTER1Zk8rR1czVmgzNU1kdW1EZlg0ZFFPSC9oaG4w?=
 =?utf-8?B?Z096Z2RibkkrRVVUKzVaRjJuelM5TnVGc1BaejVYMUNjOTJHWXNOeWRiYVhP?=
 =?utf-8?B?a0ozbTFOdWdBUDBsSlRvelVqT2l5aURWQnE2WmdVdEd6ZGVsQWkzYzlvNmVZ?=
 =?utf-8?B?M2IvSTgwK0RtM3FISVFuZ1hOMTFETzNvMXRjTFJPR3VjQ1pzNHdyaGdlT1p3?=
 =?utf-8?B?clNILzMwN01lT2UwdVI3MG8xTk5Lc1hzL1F6TWRSVUFhNWhzOVdFTXFkNVQz?=
 =?utf-8?B?RWoxVERGOUJmQklWY3VSZmpIOTg4NlZ5Vkdac2VQU1pGRnZKcUxMR05LNjhp?=
 =?utf-8?B?SUhZQmhieWJjNkVYaS96aFR6RVJnK1BRMEtMek9kYjBJMURySTJaRGlPdDRh?=
 =?utf-8?B?V1JzVWMySlZWMmc3L2ZiY0hNOHNGMFVBeWxSbTg2OWxEWXQ0Z05qTXRMWDl6?=
 =?utf-8?B?TFo3MnV5a3BVOThGVTVjVHZkc3lOVEVxdGU1UThxUDVBdXJVbXkrakM5WGIv?=
 =?utf-8?B?TVZocTJOdCtGbEhtTDNkTEZxRUJDL2ludGt5OTBFdFo1OGQ5WExFWW5wNVQ3?=
 =?utf-8?B?WkY3bkEwZVpjd2dwZzNLVm1qQ1lmaEFuNjVuWlhia0FEMDE0RWw2ekw3dis2?=
 =?utf-8?B?SDZCdEF3SWExM2ZaTUhtMGM0Wi9IektXMTZGMUhzR3RISlZUK0Zra1VwQmlh?=
 =?utf-8?B?YVVEaTNpeGk4SHRjWTJIMGczVnA4UmlrOXdrcFUvREFtRG5vRzQvWkNiTWc0?=
 =?utf-8?B?d09EcThJeWVGVzdOblkxYnFPVVdvOXlxMkl4Nmh2TTlqbnBsZ2ZuVVpieTFJ?=
 =?utf-8?B?eVVTU3hqY3dXa2krb0haeWN5c0xtMWhaUGRjRi9oR1FScURvdE1FZHphTktD?=
 =?utf-8?B?cmhtMzBxWTVrbjZzNG81TnVkaGo2UlYrUHRBbUJ3dEJrYnpOTWYyNzM0QldD?=
 =?utf-8?B?L3JqaWU0eU44Z0FXa3hPTjdXSmZETFZjcHBCZ3huUnZSMjk5bEp3eUdNV2VX?=
 =?utf-8?B?YW00OHhzN0tBb0V3TU1GSk5Lc3NnVzQvZGNjVHZpa2cwcERzOTBoWGs2SWpl?=
 =?utf-8?B?REp2WW9ZREcveFVVWEtsenZHN1RkcTFUMWx5ckREajcyQmU3cmE2SUF1OVhW?=
 =?utf-8?B?VUl2dTVJaVlMVXk3QTVFN3d3ODlTek9IRmlYYjhER3ZsdUYvMlNyN3VmZ2xv?=
 =?utf-8?B?dGgyWitSNmRLbkIwUHJqQ29RTUpQNWhFa0NFM0daM2lQWk1Ia2ZtNFhFWlFa?=
 =?utf-8?B?b05QMnVkSjRVeXNZWktEeW1Od0MwRnM0djZHeUduUWh5QmtLVi9Tc2FyNGpY?=
 =?utf-8?B?M0M0NEZDZXZmd1c3aE55MzZPNWcwdktIdTJCLy9EM0VySUY5NW1NcE40NmZj?=
 =?utf-8?B?RnZwWXZRdjRjbnRZNndEeEk5VmhJdDE5YlROS1A1VDd6QTlhZW05cCsvdWdT?=
 =?utf-8?B?VGJWcjV3cHMzM1kvaTJHQlQ5RldURDQyRXhMeUJwV3NwaStQbDhuYmhzaVhr?=
 =?utf-8?B?VG9LenY3NlQ1UENVYnpTc092NGkrdTU4TCsyRzNuTGN6a25obnR3dz09?=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 227022ea-a96f-4ea4-f6f2-08df575e221f
X-MS-Exchange-CrossTenant-AuthSource: AS2PR08MB9075.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:09:52.2663
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3c6F7L7zmMNscN16DCazzOt2rg1IL8pDzkiIIb2Rfb462Hx6CQ+RcoJr2CzoOWaOdtudatQ+YLul3kGXhpfgyw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR08MB10794

On 12/11/26 03:45, Muchun Song wrote:
> 
> 
>> On Nov 3, 2026, at 07:13, Konstantin Khorenko <khorenko@virtuozzo.com> wrote:
>>
>> Every memory cgroup keeps, per NUMA node, an array of pointers to its
>> shrinker_info_units, sized for shrinker_nr_max ids. shrinker_nr_max is
>> the highest memcg-aware shrinker id ever handed out; every superblock
>> takes one, and it never comes down.
>>
>> Keep the units in an xarray per memcg and node instead. Every memcg
>> then holds just the units it has, not an array sized for the host,
>> and growing shrinker_nr_max touches nothing that already exists.
>>
>> The units are still allocated for every memcg up front.
>>
>> Signed-off-by: Konstantin Khorenko <khorenko@virtuozzo.com>
> 
> Hello, do you have time to respin a new version?

Hello Muchun,

Please forgive me for the delay.

Will do today!

--
Cheers,
Konstantin
