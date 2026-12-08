Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796702006;
	b=HbJxxLwEJyTjY11ntg0iy7dZ6LJaoeqIggN/HJlHlGdDi0hBEulQ8NXqT5kM/goguWDr
	 AR9RRXfo+2/RR8sRTYNxEgsVozh/yC+1sNfhc2lrBcFVSteQDZEwxX43CRd4nCZBZLikV
	 HzNHMeNoTnobuJA5I0XekHz7qWOq/M14MFiDxwgFpVLpqveDyhwmYmh7pBrENCrQ7D0vq
	 +Dx/d0pRiJvEpTv5NkL9zhVmZW5lKfbt+LVhXU1jCC5lEL12M+3jLqy+NOrb6/njV+RfE
	 tU5RKr0R3kbCpSvVkjSGpoDjkHlTmGq2dO97xJ1VTQksf8nGnZGPFzi7Hkyq5rNwQJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702006;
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
	bh=LTW2eG9KhAuUAdHuF9KXs2S5qEHNNr27M3HT48qUBKA=;
	b=GldjAfmkwsWshHamP7S9uYV7n3fPGliZsEn7g8g5j2FUA0z+ReK21rEquRqapve1mR4a
	 /c5J7VDMY9rLkzildW5LqPUhIpdpemekHuophwgGzO+xqIww9azPn3crC4tGbz773bWKs
	 hSQ5CFUZWpt4p6RniBSfiIpdCd+T6hY2m157WUMijUqhj8otTy5PopN6jPns2FfTg8ykC
	 ovjAPntBu9I9UnoYbNerBDjUUUU0hXzSQymvchf+JaXEbrynMugnE3w7kv/IsONsTHFcQ
	 KbpmCCkvugB7jrxQYplz0bKn5I4IkIXjI500LAKWA73AJLaf6IYSsG8B7btLoT9q6yQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Zac4439w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.62
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012062.outbound.protection.outlook.com [52.101.43.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD46606A32D;
	Tue,  8 Dec 2026 03:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD46606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Zac4439w
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U4Lf4i6bQDa+5eX06Xh5LTg5CYF87misO14o8AW3f2a2VOo1Tz1vihu/FXbl33mTm5oSXPEelfqIX4ZxJlyZtDB1oLHroan5j3zyBMMBPz8+jVghvQ2mSg66Y541mIIrmsoY3H+cMa3FWveHUSY+B3BtpbMpEhVj/4DYDYKkW1T6/qsd1gkZcehLP+Wd4d0RkV6Skj81dmY1k2m/EOt+6qEILJhqlZq/q7ZF6MCgK9jeQK1Kj3DC3PzjIF2V3um4onxVUf79ioICxBbL4Vmeq+ykrsScVObiRVDfJKSTz5rhrK027fZkFIgICLANKixr6jAYxiE75q1xe3H0RzxQJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LTW2eG9KhAuUAdHuF9KXs2S5qEHNNr27M3HT48qUBKA=;
 b=l3GLeuYcejgYEuWLgNLduhj04Sqg2u5GHHapSxJmJ48MJLXyV1OmuT+sq2JFXyRUbzYNejIXorn0yi7PFxgCr0mVAVALPTt68r7Gm+xJH79+Gi1ZMvZGVwunYxv9CCFCkqpaugUUrqcql3QdqKYvVpdwsSI1CpjMnhJ85QB2WQp+OUBW6jT7GOGlL/YQDNvo+Y8E0E97NW0PjXtt8Z958l2WEuHEkByjWsTEaWWyWLG6jvD2Za/O//oNV3VIhdZj0Xk1yxko6vwTsZ8VgD/MYPCC2EXDOudfHxyiARDxuHDSvja5N3ru9djto+998+VI/HwhOoVsk22/Koo1Sbss2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LTW2eG9KhAuUAdHuF9KXs2S5qEHNNr27M3HT48qUBKA=;
 b=Zac4439wpl8d8Qp722SKSO8oH8jU/uASYHTqYAP0BPlde+LA2G6QTOJWMU3AgKSJBdoyK74lPbuHfvROh1PzCggpB0r40gIHwoOmTjzE8PZRyrh1hm+w86oXyw8MrwED/N3/GktQiDx6EtQKMZBzdP6fSbqVpnn+kz8OwZ0wQl8yzSrjWq9ClToliO1EHr5Tesz+zT+3zwKQA3u0V8VUAycrFYlZbZ9HLLChbHSrOKCLMfHm6hTTjjdHaxhEPVNF3JeL+PrL/OFeCNWZ5/RM9HRe/sPoLBgO3K6KYaptB+zRfNZMAuWD7K3b7umj3+DxWXLdHkSuv8lauVQd51QTzA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by CH2PR12MB4133.namprd12.prod.outlook.com (2603:10b6:610:7a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 03:53:19 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 03:53:19 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 22:53:16 -0500
Message-Id: <DNF1PAIBRXU5.3EZ9EUFDLVFMO@nvidia.com>
Cc: "David Hildenbrand" <david@kernel.org>, "Matthew Wilcox"
 <willy@infradead.org>, "Kiryl Shutsemau" <kas@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt"
 <shakeel.butt@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "Harry
 Yoo" <harry@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Nico Pache" <nico.pache@linux.dev>,
 "Ryan Roberts" <ryan.roberts@arm.com>, "Dev Jain" <dev.jain@arm.com>,
 "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>,
 "Usama Arif" <usama.arif@linux.dev>, "Suren Baghdasaryan"
 <surenb@google.com>, "Brendan Jackman" <brendan.jackman@linux.dev>,
 <cgroups@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-kernel@vger.kernel.org>, "Sashiko" <sashiko-bot@kernel.org>,
 <stable@vger.kernel.org>
To: <daejun7.park@samsung.com>, "Andrew Morton" <akpm@linux-foundation.org>
From: "Zi Yan" <ziy@nvidia.com>
Subject: Re: [PATCH] mm: set bit 0 of _nr_pages so that it never reads as an
 objcg
X-Mailer: aerc 0.22.0
References: <20261208-kpagecgroup-alloc-v1-1-8e17e17687dc@samsung.com>
In-Reply-To: <20261208-kpagecgroup-alloc-v1-1-8e17e17687dc@samsung.com>
X-ClientProxiedBy: YQBPR0101CA0354.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:6b::11) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|CH2PR12MB4133:EE_
X-MS-Office365-Filtering-Correlation-Id: 29af0ce6-76c4-4827-cef2-08df54decbb8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|5023799004|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261026121527099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	5tbE+9N1rznu1UEMcvWwACAOfKh9rJnSrsGtOXss3jcKjVp0S5Ar2fV8Bzc8mP/b/xd7LSbJjRCc+H4Tx/qbGgv/D5XWQ2Ahps6endS9Bv+bzV87aOsdJxBk25JuDhwS+P/x4H9/BwHaJYHN6oJ4Mh1d8zRuPUz/j8jx4+i6cbS2jmB1KA79b0//QLvwg2FzA42Z4xPuKyDnJTnB+SO18MjCUll+Qmlo5CUW+GyrXEqqO8LNKzDRTMOUq81s5vN3O4VvSsoBU+kLoTtALdfbCn//N14H5GeVlkfGt+yll5wvm9LcAX/KU42a6svWoUQH90QZtPcFS9M9DYe4qyEb6EXQL66LBlGOEeaELwZCtl9m/1riLV580gJFUijTQkMX8mGynVCV6dbALRGKRkB4hkZV2hBKbSuxQL47cPLSw4uM7bsyIBeFxZHbedt4gFIlo0b1osLq8HwYHiNmWLMc1ffRKbZ6ZkB64P5nTwX29sjpoD+c7xT8WL+WoH2C+nDKMfGls6W9PcLzjTuq5hmJRFyifjN7Led1d/jOQHX4ln7TUEge4v4IcSsLAKM/Mdx+VbfOYeHjwD3KWn6+JHMHx/JJOW2ioMFzSp7W4k3C9e/JjoVF4Pgb45BWapn49o9uLu7MMfcVcrgN6t7P7fJ/NQeN0gi2flPsJu/pWkKZJuQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(5023799004)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?anl5YzBoNFVpNkYwYlpTTXNoMTdUdUZLdnlGOGptd2tzR0JETnBjdWxSbzJa?=
 =?utf-8?B?dVhwT2hNZk5CVUZJRVpUTmVvS1dkQ3UrdEJ0eGpMeWZSRGMwbjlYZmF0RjJv?=
 =?utf-8?B?OXJ0cllZam5yUXVJMGVueUh2ZnFTYVdvTWZhamRxbHZIWFVqNlNzenJXb0dV?=
 =?utf-8?B?OGM2d2svVzZoVDBQRmJEWFBxb1VGTndQOXBGbnlUNFExaXFvMUdjdWZUa2Rz?=
 =?utf-8?B?Wnl3blFzWGFiOUIraERzcWVqSkFraUFqUDFxQWJQNGlJT3ZuclYzNGd0MXZG?=
 =?utf-8?B?cytYOHQ3SWdONW1rNnNYREZidyt4b0dNb090MlZlZkoydW5PS3JSSXdXY0dH?=
 =?utf-8?B?UFVOQlNvdDM0Umk2S214OUNrYmtqUjlEN1ZVU1dqN2lRR2FQNjJ5cVhzSVVU?=
 =?utf-8?B?VVQvQVdTZVloNi94NDdYVmoyOVlXZS94My85TjZqKzJnSjRzN0JoUGpwM3Yr?=
 =?utf-8?B?QWRZTE0rbjZ2WDFIK0owRmMzTW85cUR4T1UvckYxOU1jdjdoMXRjVDBWTXVi?=
 =?utf-8?B?ZUZ1Sy9Ram5YbXhhclN6alBZeG1wcHc0bFhwZHhmbHhka0FwanFMTEIyaitZ?=
 =?utf-8?B?S1E4NCtiMGV4WXVwS2gzQlJkQXJxM2psbk52SHJZazNhVmVBVjhTTlhyNDRZ?=
 =?utf-8?B?NHhuWlh1bWc3SVB6MmZqZmZVcitzWXpaNUV0SmdHV2hyZ3U3SVFQNlJwK0M0?=
 =?utf-8?B?N2hDRzNoejRBcGJZL0U4ZEc0c3FnZG4xRjZxVjN6dlAwWVRNRU1adit4OFVp?=
 =?utf-8?B?djA0VWNlUEhhVmV4QzE3YnlwMTdvdmN1WjY1SksvMGpDNTlqc1oyei9TTmJW?=
 =?utf-8?B?YjkxUkV4U1c0MXJ4RXZkQ3hBajFDODlNcGlKcmQ1cUI3aHc0TnpYYUxBUmxD?=
 =?utf-8?B?L3VXVEsyTEt5SUlzdUtWL1RhZXJud0twNXBQelR4dFNIeWsxd0x6RkdNVWtF?=
 =?utf-8?B?YVJYVG4vTUc5cXh6NXhnejBrV2hqWEFsL3pjWWxSVEhlMWtuYkxEaEtIV3dz?=
 =?utf-8?B?YVlSdFhRYzREd3oyWlk1emJZY2htNi9uUGlCWEMxbjVqRUswbHJvdGlLaFVZ?=
 =?utf-8?B?UkRadHloWGg2OFd6YmFNT1hjVDN6a01xcmNhbEMrRUJxWHE0OWgrWi9xSUpX?=
 =?utf-8?B?cWZNcjF4amJMNjUzRDM1V05tWXVWOCtmTzFmbGNFazB1QWxONTdPSzRLd2hR?=
 =?utf-8?B?cEFVcTdBUjdPTjdDRzBkckdxbEIrYmZPSDA2eFU5alVRTXlqMEFkME5oM2Z0?=
 =?utf-8?B?c0JxZ0Z6Zk5zakQ2RWhhUFdJZUpKdnNLQnora3RBdHpBSWh4SjUxMmIxanlX?=
 =?utf-8?B?M09xTHVGUnhTQUxqUFVuUitPSEtTOFhuL3dnRUxLaHRhZmU3UHdncXZXV3kv?=
 =?utf-8?B?Umt0WWhlUmptTWVoVC9FMTBxVzR4Q1JtNzdSc3NwQ3BMQ1RNYU45V1pXbkN2?=
 =?utf-8?B?a29yMVJmZkNhckd2dFVaNjA3Y1VtRUtWRDJORlRnRWZEcUt3dWRhdkl0L1Zk?=
 =?utf-8?B?dXg1eThRM08vb0xFYVVLMXFsUklxemtDajlWUy9yQ0NtSmNUcmtjbjRRYWNI?=
 =?utf-8?B?QjlDVE9GRVBUc3lTcTBBU2RDcHpOb0NJRGdGVVpyU3RuNWwwTEM3ZjdoeDFK?=
 =?utf-8?B?bnZVSS9UVC9xVVBoY1hmeTBJRWltRFJpVzFBMnZRT2VER0YwMTRYOXJtc2h0?=
 =?utf-8?B?TEJaQmZaZjc5K2JyeHF2NUwxWFlMelFvcEV1Ly91dzFQcG1SdUlLMDByOFMz?=
 =?utf-8?B?UTF2ZGh0b3IxUForQzRDNlEwR3NPRjVRcmtVY3MxTkFVN1RsVHhwbkNnbGJR?=
 =?utf-8?B?ZThlb1RHam40QWJ0ZmxCNmxTYjFmOTUrUVg4ZDVBK0RUeVZKU2xES09ORHZT?=
 =?utf-8?B?LzVSTU56L2RjVGtyZmk1c3BWRUdLWW5pZ1JtWTFuN3RYVmlzbUNvbUlaYUg0?=
 =?utf-8?B?em82ajJRa0FwZTBqVkZBSFhlNWNwa0dwTzdla0tCMVcrWm94THlodE1vUlpj?=
 =?utf-8?B?Y1YrdTkvTG1DM0Y5TjBYaGZRMjNsZzh5Z0J1b1UyL1VEbCsyZXZUTHNKSDZW?=
 =?utf-8?B?SDlyL3hudHhHWE1kNXU4dGx5aFpCM2ZhSHVlc2loMndraDFPdkFsTFZGMkZ1?=
 =?utf-8?B?MWVzU0hLL1BZR25UUllYUWNQMjdrNnFSdlFGSFI4UnZ5STI2S1VYd2FsVlNR?=
 =?utf-8?B?aEoxQjJ0aDhETjlOQzhJWEVuMzM0cWlXckp5NytydDRmMWNZYXhuWW90aTM1?=
 =?utf-8?B?NTdCQUhMeFFMZDV6SURyU1g2VnYzbklPcmJPZzJUL0I2K3RnaU1pSFo5YzRa?=
 =?utf-8?Q?kAB7v7X28WK1TfJZjW?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 29af0ce6-76c4-4827-cef2-08df54decbb8
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 03:53:18.9135
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uS5fTZXhD0nTtN/FPUIi3sHIh4KdxliJI/zIpMhyygjEaHxmLQJ/h7mZYyFm0Fog
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4133

On Mon Dec 7, 2026 at 8:11 PM EST, Daejun Park via B4 Relay wrote:
> From: Daejun Park <daejun7.park@samsung.com>
>
> page_cgroup_ino() can see a free page as a folio and then load its
> memcg_data after prep_compound_page() made it a first tail page. There
> memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
> objcg pointer. Reading /proc/kpagecgroup as root then oopses.
> print_page_owner_memcg() can oops the same way.
>
> A PageTail() recheck after the load misses a folio that is freed
> again in between. Set bit 0 (MEMCG_DATA_OBJEXTS) in _nr_pages
> instead, so the reader gets no memcg. Make _nr_pages an unsigned long
> to keep the bit in bit 0 of memcg_data on 64-bit big endian.
> page_owner tests the same bit to print "Slab cache page", so also
> check PageSlab() there.

Alternatively, can we limit the changes at reader side? I am not sure we
want to make setting _nr_pages complicated because of reference-less and
lockless readers.

I asked LLMs to come up with a reader-only fix. Since the overlaid
_nr_pages is always a power of two and no larger than
MAX_FOLIO_NR_PAGES:

1. 1 << order on 64-bit little endian and 32-bit,
2. (1 << order) << 32 on 64-bit big endian (the other half is 0, since
   memcg_data is 0 when a page enters the allocator).

the reader rejects memcg_data if it matches either value above. A false
positive is only possible on 64-bit big endian, for an objcg sitting
exactly at such a power of two, and then the folio just reads as
uncharged.

The patch is below (the comments need a cleanup). A test on arm64
similar to Daejun's has shown that oops is eliminated after the patch is
applied. Two udelay(200)s are used in two separate runs, one in
page_cgroup_ino() between page_folio() and the memcg_data load, the
other in __split_folio_to_order() right after clear_compound_head() of
head + 1.


diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 80a24aad35de1..a85952c977824 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -15,6 +15,7 @@
 #include <linux/hardirq.h>
 #include <linux/jump_label.h>
 #include <linux/kernel.h>
+#include <linux/log2.h>
 #include <linux/page_counter.h>
 #include <linux/vmpressure.h>
 #include <linux/eventfd.h>
@@ -24,6 +25,7 @@
 #include <linux/page-flags.h>
 #include <linux/shrinker.h>
 #include <linux/irq_work_types.h>
+#include <asm/byteorder.h>
=20
 struct mem_cgroup;
 struct obj_cgroup;
@@ -508,6 +510,50 @@ static inline struct mem_cgroup *folio_memcg_check(con=
st struct folio *folio)
 	return obj_cgroup_memcg(objcg);
 }
=20
+/* Where folio->_nr_pages sits in the memcg_data word it overlays */
+#if defined(CONFIG_64BIT) && defined(__BIG_ENDIAN)
+#define MEMCG_DATA_NR_PAGES_SHIFT	32
+#else
+#define MEMCG_DATA_NR_PAGES_SHIFT	0
+#endif
+
+/**
+ * memcg_data_lockless_objcg - decode memcg_data loaded without a referenc=
e
+ * @memcg_data: page->memcg_data, loaded with READ_ONCE()
+ *
+ * A PFN walker that holds no folio reference can take the first tail page
+ * of a large folio for a folio, and that page's memcg_data overlays
+ * folio->_nr_pages. Rechecking PageTail() or similar after the load does
+ * not help: the page can become a tail and stop being one again before th=
e
+ * recheck, and a split makes it stop being a tail without any free.
+ *
+ * Decide from the loaded value instead. Read through memcg_data, _nr_page=
s
+ * is a power of two no larger than MAX_FOLIO_NR_PAGES, shifted into the
+ * upper half on 64-bit big endian. A real memcg_data is 0, has
+ * MEMCG_DATA_OBJEXTS set, or holds an object cgroup pointer, which is a
+ * kernel address and so lies above that range on 32-bit and 64-bit little
+ * endian. Should a pointer ever fall into it, the folio is only reported
+ * as uncharged. This needs nothing from the paths that allocate, free or
+ * split folios.
+ *
+ * The caller must hold the RCU read lock until it is done with the result=
.
+ *
+ * Return: the object cgroup @memcg_data points to, or NULL.
+ */
+static inline struct obj_cgroup *
+memcg_data_lockless_objcg(unsigned long memcg_data)
+{
+	if (memcg_data & MEMCG_DATA_OBJEXTS)
+		return NULL;
+
+	/* The overlaid folio->_nr_pages of a first tail page */
+	if (is_power_of_2(memcg_data) &&
+	    memcg_data <=3D MAX_FOLIO_NR_PAGES << MEMCG_DATA_NR_PAGES_SHIFT)
+		return NULL;
+
+	return (struct obj_cgroup *)(memcg_data & ~OBJEXTS_FLAGS_MASK);
+}
+
 static inline struct mem_cgroup *get_mem_cgroup_from_objcg(const struct ob=
j_cgroup *objcg)
 {
 	struct mem_cgroup *memcg;
diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index 81ee0ef8f4a5a..70fa1a6dea41a 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -462,6 +462,14 @@ struct folio {
 			atomic_t _refcount_1;
 	/* public: */
 #ifdef NR_PAGES_IN_LARGE_FOLIO
+			/*
+			 * Overlays memcg_data of this page, which PFN walkers
+			 * holding no reference may read. As a whole, that word
+			 * must read as 0 or as this count, a power of two no
+			 * larger than MAX_FOLIO_NR_PAGES, so keep the rest of
+			 * the word zero: memcg_data_lockless_objcg() relies on
+			 * it.
+			 */
 			unsigned int _nr_pages;
 #endif /* NR_PAGES_IN_LARGE_FOLIO */
 	/* private: the union with struct page is transitional */
@@ -524,6 +532,9 @@ FOLIO_MATCH(flags, _flags_1);
 FOLIO_MATCH(compound_info, _head_1);
 FOLIO_MATCH(_mapcount, _mapcount_1);
 FOLIO_MATCH(_refcount, _refcount_1);
+#ifdef CONFIG_MEMCG
+FOLIO_MATCH(memcg_data, _nr_pages);
+#endif
 #undef FOLIO_MATCH
 #define FOLIO_MATCH(pg, fl)						\
 	static_assert(offsetof(struct folio, fl) =3D=3D			\
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index d74eb3714bf45..591ab900f26c1 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -395,11 +395,13 @@ struct cgroup_subsys_state *get_mem_cgroup_css_from_f=
olio(const struct folio *fo
 ino_t page_cgroup_ino(const struct page *page)
 {
 	struct mem_cgroup *memcg;
+	unsigned long memcg_data;
 	unsigned long ino =3D 0;
=20
 	rcu_read_lock();
 	/* page_folio() is racy here, but the entire function is racy anyway */
-	memcg =3D folio_memcg_check(page_folio(page));
+	memcg_data =3D READ_ONCE(page_folio(page)->memcg_data);
+	memcg =3D obj_cgroup_memcg(memcg_data_lockless_objcg(memcg_data));
=20
 	while (memcg && !css_is_online(&memcg->css))
 		memcg =3D parent_mem_cgroup(memcg);
diff --git a/mm/page_owner.c b/mm/page_owner.c
index 09a3c2958079e..c28678a142cd8 100644
--- a/mm/page_owner.c
+++ b/mm/page_owner.c
@@ -584,7 +584,7 @@ static inline int print_page_owner_memcg(char *kbuf, si=
ze_t count, int ret,
 		goto out_unlock;
 	}
=20
-	objcg =3D (void *)(memcg_data & ~OBJEXTS_FLAGS_MASK);
+	objcg =3D memcg_data_lockless_objcg(memcg_data);
 	memcg =3D obj_cgroup_memcg(objcg);
 	if (!memcg)
 		goto out_unlock;









--=20
Best Regards,
Yan, Zi

