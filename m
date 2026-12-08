Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796750034;
	b=yvK/7xHSve5lk7LfY0BgqziyrB5T0BM8oqCPdRjRUEtEh/Xq9qkIlf9SvYxi1coj3zFb
	 6JfHcs8y7DSf2T+lTA6eMMCizdzb8h8OrEs3nrpKG+/mnkPyXtn9oeRQexrHa2FdZK62h
	 YWayF0FNTEavbMN6qsq55j3Q1vMje5DGk7Y2iHMdXX3d8t92HJ1Btf2pLHKnckVbJ8Oa5
	 7elXDCvWcFGETwwr5kgz29j8sUzndzjAQYTTJ6gBgwp2vQvAn3pXoq8lpmfk6MH1U+mQL
	 891IAeALcF+2OBw6aVkZsSJYLJn/bARt8RbPtxdH0+e/3ejroKA6aJ7DAVwg8cPnD0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750034;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 X-MS-Reactions:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=8lV4Gp33tZRE4nzDpzQaXdNlBYLHXHh+wAbhE4VpxCE=;
	b=XMBGA1HJAAooYlYoHR0pvZNGSmRfi/d3ZfbLSXTL9j/iKDio81CdJog39GngjwzyiaMA
	 Ci/lTlekbIEZJH5h+9rlRBDtmE6QezkkwXLTNvh0gCFy7XiJrtV6syAqrzKWj30nuKaqp
	 oStnYjImSpvjiC/cpjp1UZHh8UtM/dW/D9YPHbvKO9VnztgiHNCqZ7+SYbVdsfiVEeTAC
	 aUnrWIK1qjezNpMHueEZFzKR4wcpgMlfRDjBSEFbdhMr5J2APiCjY9INdM3EqqTilOCs/
	 ZK4JQIS3SrxOX739Z5+ls7upmmLshHRKN/hA9Dv2vWtULzxAotDRg6E8DgqBboYjUMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=W4T4b2A1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.40
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011040.outbound.protection.outlook.com [40.93.194.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A680606A32D;
	Tue,  8 Dec 2026 17:13:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A680606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=W4T4b2A1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BTWzZ721U2KWp7tqdTExspEbp81vcSFsb1vH4RmA9ZX699tx7O0dR1w38u5Uz6F5xxLq+1DvZt9UlGP41ZYVwMN1JD7PeFtSF6CCD76uF1Xga3ff/T9MyiCSTXvqWNDmwQz+7R3KILeV2AQTaPq1cqAj4VzX9DocjbMsa0n9tWB8DZsE/Jz6+nVzOa7EEbQHp5ZbZH8AUIJ6bMV4lT+WO8xAZDdXmkeHNibMIt76uIqD7UAFnSB6Jx5Nav7mn7JuFut0n+zicOnwzM+3CoIDa6EQXac0t0zWGW4PyWQZaAD/36XpLNpDivSYjxBvxJn4h7+rXMzfvKpjtQLf5QdBCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8lV4Gp33tZRE4nzDpzQaXdNlBYLHXHh+wAbhE4VpxCE=;
 b=oB87YGkhJRsj1zQnXefEwF+OR9Y1bxox5zWJ8R4z8ClVWSckcBquEKyt8IIcAnwwRy2wIIoIEe31ZgZdxjDxLlQQrWAqD/3DiAUOyIJHs0SYAOTe2jqqrEmQvzNmCbfon+hbyzGeFdVdsqUCJb5rPeW1gKlD2Zs+6tPDzqzeCj4x+lLDTXwiIf62HtejC0AUd6/C3rqxwgM5Y918gVFqUzWeZez6x1ciSuXVlwrm8wPN7AJBhioyKzBCm+7c07XHBikftXnrndIxStKHU/CMWgZqIOL3HkronQBFKmNKK4SMvEux8IcrrsN/LkovkpK/WXxeW7tXdyq4L987jiS7wQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8lV4Gp33tZRE4nzDpzQaXdNlBYLHXHh+wAbhE4VpxCE=;
 b=W4T4b2A1cOd/G0L75+ORi4S6UG3Vc4Q3lBi7MBLGjn/pJ4dFIBhPzO0QLguZg2BnrWWUDtzVq522qLniE+sbdEIj/F/8lEDiDJWy85z2DhCpM2+ouwdxkWFbksSJ/zVDaWq1zagCoDdocYMqZiGMF0yA0xlO6TdbRZcFRtqvCZRqzl6KfWEMDA7XXXaGiL3cGxsPEsU4wNk+ByLPwCSgwo/SL/lLHkTx47TNKZ+zIhi3M344IYqn0A4pazuRX0rYWuncZNSv50TrZMz/WI47M0TIy1hjpzQoxbkZamFPAvm8ISwB3LAXgxmfgoEA8e/ZSltouMVn+ABKaNsmwDVy7Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 17:13:49 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:13:49 +0000
From: Zi Yan <ziy@nvidia.com>
To: daejun7.park@samsung.com
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Matthew Wilcox <willy@infradead.org>, Kiryl Shutsemau <kas@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 Harry Yoo <harry@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Suren Baghdasaryan <surenb@google.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, cgroups@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH] mm: set bit 0 of _nr_pages so that it never reads as an
 objcg
Date: Tue, 08 Dec 2026 12:13:47 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <BE5390E7-9596-4AE8-A757-192B847F9F41@nvidia.com>
In-Reply-To: <f8c7c99d-6454-43b5-bc58-95863bf9168d@kernel.org>
References: <20261208-kpagecgroup-alloc-v1-1-8e17e17687dc@samsung.com>
 <DNF1PAIBRXU5.3EZ9EUFDLVFMO@nvidia.com>
 <f8c7c99d-6454-43b5-bc58-95863bf9168d@kernel.org>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR03CA0006.namprd03.prod.outlook.com
 (2603:10b6:208:23a::11) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SA1PR12MB5614:EE_
X-MS-Office365-Filtering-Correlation-Id: aaefd129-a359-4899-74ea-08df554ea031
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|4143699003|11063799006|6133799003|18002099003|22082099003|261022105027099003|10067099003|56012099006|261028144727099003|261026140227099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	aCOASD5T57SxkpyqFvzJvP/UneEyH2ktDDlc+NTH1o6YWVA7NZ++ohNBBfdLJ1SE6fflKS/TLhAYKTjKxn24s1kpXLEpwZNQeL9mS02BPG/gwxFfnA3YQUkSAgsHigaAf53Nlc9CNVv1qx/uWkRB5t1MfHzi4E+BaJaU8dPB+ee2gP6lpBGWCYoN8h5WneE76xzS0VlIvwH+UuAJF2L3rWoCqkTlzrZ0n4yas+vEY0KToj+5MiW69yiRJSv+k7nXup8gsko/6oHYGtC7YzxOyNrpQOV7q0dTWD9nGtWcfjv2kW/xjIPMZ8SXdzGQnG6h3WtKYBeU5tEAlXe/9g7hsTa1NS/js79Eu3irzlZcEYjLPRRrIjJ4iHGRY9BzsHyWOBvjaAPYw67RcsD6w7oZvmYsgKMYnT6kW5ptSa9t1kBbxHGtktJeCHxF7Gnxo8G7Dg80NRUEBRN+K4njpG3IHe6p7OZx89zTVX0rpSyp7RVww4VOVKicDxYB1eWvzl11/yVhu/3BrfrnJmU/JM5zm1VLHJBVe4Py330POWUeyhAYEpeVFP8qlCIUOXVDjtJoWbJh/f8ihHWYqy7pVn1vwXwTx545yQy9tEO9VqjdZpLsILv7mh5KgrxKDT8Ub1CF/4YFVabkrGEZHGrvWZd3DEpjd6bgQygYcds0pcJez5g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261022105027099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5eAiWUJnNf6gWHRMUP4udAEH8OnV1D5Whv8TT6TRGYSviqqXpHxDYxfJgrCh?=
 =?us-ascii?Q?W35P+MZtrNZfOSlDlFTkwsTf+jkDlix8eW3IWUQvBmZbh0hnWQE1bP7VEqiA?=
 =?us-ascii?Q?rcS38HRqxGKV78CY+nowZBZPk2hgXbj8RWXLXZg27K4yRLNlz8nXlfyGFa4f?=
 =?us-ascii?Q?Q9Uy+tcQf/xqn8waVC8tIbvL66idmsdDaup+g3KHU8q6e0sIHNAo7epEz/7n?=
 =?us-ascii?Q?nBAJ4gmxh49v0o4fYgi7c3LuXlBVwSopVbeRuDza03Jzroy9ou/DnZ0dXIQ/?=
 =?us-ascii?Q?w0vZjuo/+IJ4tH6UgIpUL9fdf0/4szAEwC/dWC6pfwFjHHZc/4OCnuu/ifB+?=
 =?us-ascii?Q?N0UsIh07nzcRxv6LlM7psn+NkP2H/6RBESHz+GeXyiE5MBh3ypLsO2SRTbtJ?=
 =?us-ascii?Q?FGpmU7Et/FTFFz+c6tyA3XetcYKUYmHFiVp7C0WAxA588JKOJlYDeAt3bzVJ?=
 =?us-ascii?Q?kkfwdEd3eTwlMTPDqAmsUCqglBsSY5teLlwWY73R+Wx2pPhBCE3Xl3EMnANE?=
 =?us-ascii?Q?fNJLL0YzcZAXr2E3JSjG9qo4ZJvh5azeU0ZbQQp15rRzLkZFDeFydfTEl7ZA?=
 =?us-ascii?Q?YNvRAEXNXJN/moNasj//mkcXTchj5skpOGOMlfldSeGF9Onz7VqzKOa8advx?=
 =?us-ascii?Q?y3W2uK+t3veazfbbfwLPtIPdYlY74fyEirv5vSrb0UNLMSto+EK61z/jReQi?=
 =?us-ascii?Q?ffqdLjSV/U7m/SIIIn0RD9KWTM2M8ZJQjYzO5Jglpxgko3p5StIcTjP9GljO?=
 =?us-ascii?Q?LO1vn3SOumtY/Iwyw2eRyyNIJbvtPkNqENZ+K/6l2b+7w9fGynkPX/q+VMZw?=
 =?us-ascii?Q?ANKlyZh/Eauu/hwEBrwp3/XNUndc3J0qCpdzqXo1M6Zg4PDA6eIwOWSPgmGM?=
 =?us-ascii?Q?6vQwa4Nd7bKfMvOYkiPLAje+NJfy2v/GhYHsxwsDnX+jUCULMmreplj0pcdg?=
 =?us-ascii?Q?SBab4e8OvfNcI4e8A+4JUX4M1Gk+i7KAshGtmE62LxrOdoquXe3/aJaazKKn?=
 =?us-ascii?Q?DLOE+9GKvxrUDXxLWlIFkkjODP73J8biMIbGli15MxS/12q/1szC38MdlUQ2?=
 =?us-ascii?Q?SaPlIJW1m0Gky++Am0MyOgEG5Jcq0sq7cmasHPj6MchtPRzKHice+j1NDfMA?=
 =?us-ascii?Q?2ELBJOin5gocYMMx5+niAb7v7+on4Bt76Lr5G8H2xFfgmBUlBfCGixVafE7w?=
 =?us-ascii?Q?6dTxc+n1yMpaxI3vGpk0Fhv1xLva8jw+WSSsRUlzCrmMMIJbkyG9WVK74p2r?=
 =?us-ascii?Q?4A9k4LkqPrClXXr7pXFu1FFoEiSjV22b9VYOs2vOAT4m9y+9jIIs39bD6VpX?=
 =?us-ascii?Q?sT1LIqjjHgGsiW2UcNxNxE7H7eE8JD5fAINWZiCvo2o9a1lvEl+QrYxv3nO+?=
 =?us-ascii?Q?Tgv1cDSUQ9oyicmFgHvV3LTcxRB7hbqTpFAhH0biw8ufL9nAY8d/DGcjrpFi?=
 =?us-ascii?Q?uz6PDUG0uyVho1N7Vlw6V7SgRVsmZc4bgZzjxhdjy+4FnUegzjnwIsu4NcQ/?=
 =?us-ascii?Q?MylJ10dVqqcKGHxDMiHwdFKpm93mmdcmXYcI0QDo9eQr9cf1HXUAvABgk73i?=
 =?us-ascii?Q?TnbML7UPoxMU2pXA2PRKG/K374EhZmIUw4b/VIcETycgCibOAR8cNGdPo3mQ?=
 =?us-ascii?Q?VreO2zUzdnRmWFpLrEZUj9oXjXRpIbb5TYoWMksHd+PuoqY5jcKJKoYcXt9h?=
 =?us-ascii?Q?L61BXf7opKvzLsGaoTPfHx/EU/0zeu5YFM9YJkbyswRGmu1uDW87lh1nKLL/?=
 =?us-ascii?Q?2KsgeaW5XA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aaefd129-a359-4899-74ea-08df554ea031
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:13:49.4679
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FMo8NClilU723h4We/UIJcu8rHK02F5GZBiVqWBh5LOUl0KtfU77+Sr+0Me88174
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB5614

On 8 Dec 2026, at 11:50, David Hildenbrand (Arm) wrote:

> On 12/8/26 04:53, Zi Yan wrote:
>> On Mon Dec 7, 2026 at 8:11 PM EST, Daejun Park via B4 Relay wrote:
>>> From: Daejun Park <daejun7.park@samsung.com>
>>>
>>> page_cgroup_ino() can see a free page as a folio and then load its
>>> memcg_data after prep_compound_page() made it a first tail page. There
>>> memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
>>> objcg pointer. Reading /proc/kpagecgroup as root then oopses.
>>> print_page_owner_memcg() can oops the same way.
>>>
>>> A PageTail() recheck after the load misses a folio that is freed
>>> again in between. Set bit 0 (MEMCG_DATA_OBJEXTS) in _nr_pages
>>> instead, so the reader gets no memcg. Make _nr_pages an unsigned long
>>> to keep the bit in bit 0 of memcg_data on 64-bit big endian.
>>> page_owner tests the same bit to print "Slab cache page", so also
>>> check PageSlab() there.
>>
>> Alternatively, can we limit the changes at reader side?
>
> Yes please. I replied to v2 (that had its name changed and still does something
> similar).
>
> https://lore.kernel.org/r/adc09181-d09c-4235-ad35-0d65780f4a7e@kernel.org
>
> We don't want debug features to affect core-mm operations like that.

Hi Daejun,

Do you want to clean up my proposed patch and send a V3? I can send it
myself if you prefer that.

Thanks.

Best Regards,
Yan, Zi
