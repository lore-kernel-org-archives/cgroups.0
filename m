Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796179182;
	b=dQcJDfo/swga08badp2XReRxGDlY8be8/+FYa204+xq4p/x0qpf8hAujauPy4Enby2Fw
	 0s/1WEzYYwsJo0QJ+VOhW8qR+LUvtfJHUkBxHC624NLLSMkoZd7apDdT65mMDIkm6jkQA
	 EYj57mPYudkXYENMN7bQHgrrENIux4cyEs7HjK4YPthGXO6yQ5L3cYu7ik16D0BeUCt6A
	 CebLaGWJ7DfyGcfiV6/Wg76SnKhldeXV+Qz8yFgbxoVwf74Jv9DrgPQ9AmkM2Sti8ng5L
	 HkHTrjKrTWfkudQaGlxAWmTdOBgBPwn0i2Qk6Gllet9G/NMsDkA5A166gEC0pCRdFUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179182;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=u1yojtSiaKdx9ElojJm5rPjl6Vzcbzo/ZCUQzmZIskw=;
	b=knLTwpmtTT81coD3U0He5k3Za2UoyPBUXL5JGqlXj8zT+OFXal/7oce87DLu6/TBagHm
	 YUl8hLJVxT65A4NWOOgDcaMpKw8rnEB+1n3sS03JnvctonfdI9haoz71lOPuBDLxOsga8
	 16tJwZ1FuC9QfSwvlIYLoHTKlrum+Fw1gPRI6MM9G9kL31/eaTKg/Cn2c1dtkdwDvJxR/
	 oPY7fy7ovCJSEGtHRIljxULQkWBeHXIOvcLKw9newwKU6qUVDNMbwjKwZTlRfe5qkkSTl
	 8C7Mx6GO7rP6QrS+XMY3KsivnWbkRkld5+w/Q31B+5XVReqVwHqykQVgejeZkioaNuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hMCQg71W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.8
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012008.outbound.protection.outlook.com [40.93.195.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 169FD606DBE3;
	Wed,  2 Dec 2026 02:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 169FD606DBE3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hMCQg71W
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uK4S/w0Q2uuJCvjoetpmsHingkmuN28wJn7Y8mnwQ1uqV2SdvGggIZyUZBr9dXVnnia1OMOvyztRIPQs02RAA2HGeXmKAJmbi88eVlJ8DwYNQXns+LOmcKy5eTrf759cCzP9RkGr4hUfXWfd4SrXVeSvTJGOKp35jUnmH5FKBV8bbBdtTNgefwrLApmwYAA67/cOu8QFmvcR8tSR6dYR0TBNEgTiZWL/f0QalkdU7GbNWhuyUv7Sr0bvCe8DSIo2iC2C7dr6bx6zqJg2jybUEa9jCKMQcqeDgAdeWnMfWlzwgshNmsc4goGYW7t1focqAWc3GCWDBWqsyqj9vQTrdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u1yojtSiaKdx9ElojJm5rPjl6Vzcbzo/ZCUQzmZIskw=;
 b=M2jvosqrALNOJs4VEuu1z4Se6C1Sgh78JnfWB6a0x21vogomTOrHlsy8ZdlmeqYzcrxJtJOqcB9DDccmWAXrRbvSrVCPa+F2zKNeM0IuJ9fPEzrUwRELijGg9Ndz9rFPzU3bDCT0G726amLPhbij663l9MO0fNs8XuJbiAtw9+34P1tOLeikJmyPFn+jijs2Usir1Hmg3+/4D91pZTZL7k0JTqkHpgTg/tufX7NhigLbPTGMEIsyrTuyCaJdKvsBzMcc8gOwVmtxipYFHMXdHSAZi/JDP6/LxFIrVwDlF+HBsGM7xSLGbIeeY1qapqeXLUYUrCWVTnaTLGsVVFvf6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u1yojtSiaKdx9ElojJm5rPjl6Vzcbzo/ZCUQzmZIskw=;
 b=hMCQg71WU1OuWbsnNYEPK3whkpfEMEFWhOMts34rlileQLxdsCJlCzggM9o8P1u67OWCEETqUvCSQnC2RPzWTg3hfoqMri61UfGHyMjnxGim2xr6kYTuYHSV90ST0kpRJC6FjVBIjZnsC4DUhML2nVE3Lndy92ApBQpjI4A2WH17410LqBxi0IUZrK6q6UziRe5XBu0fbGR5l/H43WFKoc7NPQp0aHJEW8AIMe7d2PodASitK2gBzxEV+6wfkmk5Ox+XvMIdkOjSGnJ/VV+S6e5H1K/6hWfkZ2I8EGE4OuKSPIH0OisWma6nP7YfR6El1a+WIb18zhtX+1UU5d0EmQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by PH0PR12MB8032.namprd12.prod.outlook.com (2603:10b6:510:26f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 02:39:33 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 02:39:32 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 21:39:31 -0500
Message-Id: <DN9WDK12C4V9.3TU4D6FGJW8RX@nvidia.com>
Cc: "Suren Baghdasaryan" <surenb@google.com>, "Brendan Jackman"
 <brendan.jackman@linux.dev>, "Muchun Song" <muchun.song@linux.dev>,
 <linux-mm@kvack.org>, <cgroups@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <kernel-team@meta.com>
To: "Harry Yoo (Meta)" <harry@kernel.org>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Vlastimil Babka" <vbabka@kernel.org>,
 "Johannes Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>,
 "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt"
 <shakeel.butt@linux.dev>
From: "Zi Yan" <ziy@nvidia.com>
Subject: Re: [PATCH 1/2] MAINTAINERS: add myself as reviewer for the page
 allocator
X-Mailer: aerc 0.22.0
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org> <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-1-afaab853ab3a@kernel.org>
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-1-afaab853ab3a@kernel.org>
X-ClientProxiedBy: BL1PR13CA0395.namprd13.prod.outlook.com
 (2603:10b6:208:2c2::10) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|PH0PR12MB8032:EE_
X-MS-Office365-Filtering-Correlation-Id: 0923392d-82cb-4e53-ffcf-08df501d7ece
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|4143699003|11063799006|261009223027099003|22082099003|18002099003|10067099003|261028144727099003|56012099006|261026140227099003|261021121427099003|261102123227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	Kf6K4bo6ZhsO+XvuZe2UhqNjBD9/vfybewYQECKvlsgvKyImAzfryBe9P2C6J7U6O/W7snuinssV96G/mtCvi8rtNUPR8su4ZdtmahPgGW/MGibflS/O83MLQjHNgwdxqBcpoCK2Lk/zkqBW1GORk6Q2QsmX7o29WveQ9dlK2U4G3dh1lSolN0eF1Svn9Eq5xtQCgdxiyFhjA0vI6YgM2cEtIaB5DU1/zmzhVvOdTrCoFEkN5KaFUeTo3U1mUz7suX61OGgpI0b150a8E8KrQ4gO/VAqQb+4u3NjWrPdNUqyY8Ayz1tcSe0O4wOpQ1wPQNjN7ATk1/iZCP3MGd5EXyCFFAOt6n59H3Ccx4sjgZekFOsa+YUM9Z4BaAPUDCcNRDyGu23+bGDMnziBoCLCPRvK/lwG66PGzP2Rd03QESmvJpOxVdeGn60gQnUjjzoXxJ64/PNNk9lGpfHPhw21f7Cy6/1rjGGkiGkHPS45xk8K8fixT7JRrzfkM+xG04puZUES3DEoFz1PIqdZ7CpMpP67MHOgEd0Ux+kCTg3ZlIm9XHTEHKXkL2Hy8BCWgv+QG8gec4UJ+nZSJQawfuH5gJHHwrXhf6Wd73wRSJXMi+ugyrG3I7XTJ7qBvHAW3Axv4/btyRpgXBVCnGbVR9iuVgiPRhO2m+H3nStRb3Dl+RY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(261021121427099003)(261102123227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b200T3J0ai9zUEo0UnVkNU9La1oyMElQUmRYZmowMnNjL1JzS0JWdnNUdDBi?=
 =?utf-8?B?Rm1vV3R4SUpUMlpoa2NjSEp5aTlJb2xOUjhGOS83OGVrRStGVGgwYnNINHZ6?=
 =?utf-8?B?Z0hqa21tUllNOVhGQWJNZnQvczBOUmNBenBHa3FTUVo5QXZCZnpSQlhhOHNh?=
 =?utf-8?B?bWJ2QXhsNkxqTmgxNGtLWDFZRTBDRE40QzBjM0pjRjJla1NxQlB3VU5UMnRL?=
 =?utf-8?B?b3VKNEo3OS93c2dBNFoycW5YVGpGWHQ4V2V2N09QdkFzbkZEck8vUWRHTktQ?=
 =?utf-8?B?RFRDd0RkQmthYyttYnpTa0ErUXdieUUwa0o2VDc0anJWTXlWN3BWZUtmNnRt?=
 =?utf-8?B?d2VjdjFOWXB4NGc3bnBDRWU0eVRER2xYVHJzQXNXUUx1bWFmYlEzQy9PbGtj?=
 =?utf-8?B?ZGFuYWIvcllYUlN6NTBBRURVc1NXM0lDcnVxb2J3TnhLYWI0dHQrbjl3SFJ0?=
 =?utf-8?B?eUNkS3dXcEFXc1ZZSXE2OW9DOGw0dDlJL3lUekZpUWkzSW1tY09WUTNPUUw5?=
 =?utf-8?B?NmdLc2FxY3lKZEZLQVpYSVVuSTRuV0Jsdk02ZGl0TlE1Yy90WkF5ZGtjbzND?=
 =?utf-8?B?M0UveWFwTzM1QlJyMXdXNFNMT1YydjJhOUVLSklKb0NzL0cwUU1MaTVGZEVW?=
 =?utf-8?B?UmdVcDV6d0lZR2lNQlNsVlVqVGRnelNzTVVKa1dxUGRHYzZ0c2dXTFJYQ2RB?=
 =?utf-8?B?WjVjczdMb2o4NkhwcW8yU2RwaHZYSjVwU056WlVhc1k2ZktEaG5USXA4NUll?=
 =?utf-8?B?MVltS21leTF5NUR3YjlGNnZBSVVXMXQ0OUpDVUt1VkY3KzVOdGZqZkg1L3hI?=
 =?utf-8?B?YXNmNHBNMXo3cm4vSGxPblMyejJ1S0E4Sm5EdkhaSkg2dDVjZC9Nbm9nWTJW?=
 =?utf-8?B?WUVpMlhxbTVkb2lTSGxLVkpRWEllWENzaGh0Nm5YV1lsL1dyZ1h3S0RlWnBW?=
 =?utf-8?B?dHIrREgxclBGM013UTVMTVFrZU5PZmpFVHgyM2lxZldON2RnOFlOWGVtSjJ1?=
 =?utf-8?B?dUk0R1ZFT1c0THdBUGNuTDIrYXE5TjFDcEROQXZ0RGZra3N6N1ZYNGcva2NU?=
 =?utf-8?B?bTBwTS9ubmhvSW4wb2tkRE5JZFpvVkpPRkFrZjJoYjhqcUVWR09hME5pQk10?=
 =?utf-8?B?ay9SazlGMTE4Z3pObGY2MkhQMGRzQzNvWCtSOENXY2x1c01nNzNyUmVDMnFZ?=
 =?utf-8?B?WVNLWXJCUVZnQUNuQm93U1Z3Ty9pSHl0NnlDS0drSThPVXlHVktWSldwaFZ1?=
 =?utf-8?B?WlRLKzZPOFpHZWZMVEdJMzJJVkZPbmhkZkJ2aDNqeGUvc1BtK0NuWkJzYnNl?=
 =?utf-8?B?Ukg4SUp1czVEQ1FxdHVSRXRuNTZsN1h2RlFGUS9SZ0dEc2I4ZlRabllDT0l0?=
 =?utf-8?B?U09BV3JUa0JKME1sK2x4bzdqTTJrbG4rT2lHS0EyMENXN1R3NEJOdmpqVXlo?=
 =?utf-8?B?T0NBeHhRMUNqZU02clBDdUxTVWRVYU0wZU1ubGRBQ3l1dWxLdnpPVE9vS2Y5?=
 =?utf-8?B?czBQTThGSkhSQW1SYWgxNTNwZGhlbG1heEFQb2NxMUI0alBQMDJSd1VxQlND?=
 =?utf-8?B?UW80Vlgzczh5eDBVRHpVblhCTzhaZnppQk5jZWVWYSsxRmtRaks0alhDODFE?=
 =?utf-8?B?Wi8xOTRsNGtQeXpmdjRkRXlwUHh6ZWcrRTNpWmkzckxlTkdFVDBBVENlZHhN?=
 =?utf-8?B?YlRZOWI5c1JISGRTdGF1bjV6dUlqeStQUGZpemYrazVuKy9yRFZVNjQxMk9F?=
 =?utf-8?B?NjZQUHJYdkxUNWI4LzBSWWVpMkFFaHlJOHkweW5CWm5NNFZHRlJ1cVk4a0VN?=
 =?utf-8?B?MEZhaHBWRFZXZENFd3RLUlV1aGNCT1NzVjJ6QjY2dTVoTllnelFoYWhOMkJt?=
 =?utf-8?B?QlM1N2RBZUZ6aTRaOUxyanhlTVdBbC9YR1ZTeURBdWtHSnpkS2l5K1gvNVJ4?=
 =?utf-8?B?V1pWbGx5MUlVZXpZZnRISFFmdW1Pa2YrNzVDNFhNaXVRUHVBd3VIUE4zbHBB?=
 =?utf-8?B?V1Z0Z0VIWUlRYXdQVlQ2T3o4TVFaSUNrNCtyY25zNnBLWVlaRUNZcml4dTFo?=
 =?utf-8?B?dzU4R004SGMxWG5vald6TEFneTRSYjdLRzlJeFhvMVBUcGpwUUVHR3Myajhq?=
 =?utf-8?B?YkxCM3piM1pvM2NOamtLK3lpQUxqY0xsazk1bjlIT2g0djlIZXE1VmVKbWJp?=
 =?utf-8?B?eWFHa3Q3YjlubE5jWjBYNnAzNXRrOXF4eCsrN0liUmhNdnJNZkJVVDBaTlZF?=
 =?utf-8?B?aXhXcXhCQjlvM3ZzMmh5dmlRSkNZVnZwL2hMZFJDeVlOQ3JLd2ZsbzBaRkFG?=
 =?utf-8?Q?sUKq0EipVUHW4jTxPL?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0923392d-82cb-4e53-ffcf-08df501d7ece
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 02:39:32.2950
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4p5kbXiGG0HjHv96JofRVAjvZ6bK6LusUssbq546rElAlYYF+ldQV3U9OmC5rbXC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8032

On Tue Dec 1, 2026 at 11:04 AM EST, Harry Yoo (Meta) wrote:
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 895c33a99acb..4eb8aebad2ce 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17767,6 +17767,7 @@ R:	Suren Baghdasaryan <surenb@google.com>
>  R:	Michal Hocko <mhocko@suse.com>
>  R:	Brendan Jackman <brendan.jackman@linux.dev>
>  R:	Zi Yan <ziy@nvidia.com>
> +R:	Harry Yoo <harry@kernel.org>
>  L:	linux-mm@kvack.org
>  S:	Maintained
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/page_alloc.git p=
age_alloc/for-next

Welcome!

Acked-by: Zi Yan <ziy@nvidia.com>


--=20
Best Regards,
Yan, Zi

