Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796782897;
	b=zLsQmZ67RFpzRsMA85A9TjyT7QdY9jzfXcnX0ACl9Tavx7bdtYx0E0qaCGdHQklxMxaq
	 RTAy0O3fzVXOuG24CdgH4TQwogsQ27I5bm6skAhJJ3p0K+KUl9RUr8+089UxQfSun+zsQ
	 hEk3UW3ePo7HsEGioecv/3p9g8068hVcj92u3DmNxOAccA1PCafpmdZv97I0ZEGLUPPr3
	 +ynTcHQqzPuwvE9bQhxUUXB4uD9HKxggeMs659u0oPV4MPkUAFjkMFECBPgk7D+X8zUqE
	 3Z+sD8o0eGI57IgI1JJeQhPk9/BGQNHAnJL0I3CRw8UefNGM1jGjDOm7TxAw6jR9urw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782897;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:Subject:
	 Cc:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=YG+5VMgYRircJ1WFlcqNgNLUo6R1ClD4bF4/TqlbEKI=;
	b=NQfxyqFjv1x9eFZbDEPYiFo6lqKo/QLu0rx7pbV6Qnyez+g+7VHd/NMhJMCW4wWzD2rq
	 1Qkn6tReH6bmSV1uXieTJ5ggO+2ecxB2Ay6LEQcx0RxnXl2/DsMfglxW99hAOiFWE+VJh
	 VXDIcLo+OyUKIxhG3aEId5U8StrqSPsG9Hwcz5puQi+2pGTf/k2CJ0VxVwFNXcV3mGrb7
	 68qp9/8+RN+Gi7tW4O2tMAqTW14LR4YGk2ouQ49CjLg8HgkWV1pMjcp2sIx0V7VAyQucz
	 RkMTsIsFOTgx61t9LAWOF7UlNslc6vk4eLQWy1phMgjMD2y59V55ZEgBnxhhYedyGNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Riik7rJB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.49
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013049.outbound.protection.outlook.com [40.93.196.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 227CC606A320;
	Wed,  9 Dec 2026 02:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 227CC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Riik7rJB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WmM2A++llGxZ0PWod0dVyp/aBOREb8qacMtYMRor5cdexE978abS5Ba17BVTu/m5l+IZsjfVZogetfn0hS0+APyWq/c8IL34RKeLlaxgQtXibOI8Oe/2aqcEw/ARGX1eCnoYk+dQJ6e2US/6hdcR67mIi1Xp8EVhnlSn9MmJcY62oyEnovDdbQMqaiBIyVTimLrjG98Jc3GAhMvgpyPRmgZ76WVJRURGkRxF3/vab9rswSIklCeg+thXFynvswaKACLkxrQBYHRYtJIr1OYblTMj183hUG7IUA9Y04KQal1i4NwPxU4EBXqQ696Z+Bnpz7LH6SlItIr25suWIO45Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YG+5VMgYRircJ1WFlcqNgNLUo6R1ClD4bF4/TqlbEKI=;
 b=YDkIzBOVQdC1/MwZU2WZM+tPt/Yy2jZMbsvKL3GzzoYKEb0WLriYfPCdWNCD9tRwj/T2u3976rV4U/xRyB94/KKQuv65lovzV5i+7fZMo1m1CSyftG04X2gRbvQ9rUka33Uk5EcmN4PAhW34yjIQLYjI+CWmS2JrS5axtDzQxlPnaR5zJCbR5ytbGpz+etuzIHNM7qu8w95JVDAaB9Of7S7qBAs6ZpXHGlGRxKbTpPw+tBn3dOAYeahH1vLzOA3DDgZ9KsDEFl+6QT9GbxzbEHGdUKKNGIyO8JUceC1YwDijzLQNHwoBKnqkSiO55sr0l7CBk2Uq7EoXD8x2fA6STg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YG+5VMgYRircJ1WFlcqNgNLUo6R1ClD4bF4/TqlbEKI=;
 b=Riik7rJB5cVEBD/kWfKJRCh9gtegUH9Yn8xofU6U8PbHBMEfSC3crMexWTSNS8FgaPQcWQJI3wTc5GReeB5S7nN6q6zMt1y/gIxbBU7jdpMpllWj1E4mEWDMwrubo7gadEEJ1nqlyEJRc1wHHTrllgjb9wYkF7PVJ4g8DDjrYDc0ugJ4bEz2gZIySLon5HCQQ8UZDTxOjAhroBprxlOESp4LCnUPn+Gl7ON/9unzVxdv21qPUEg+9y/IEWt2ah4uApasNWSNzfH7BGyYUp6vHvGE5Kz1u6z3CI46eaVSC05qZVlOIcfCKEwDneoKh3qYAQp7CeNXrpY/JuOxl2taEA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by LV2PR12MB6013.namprd12.prod.outlook.com (2603:10b6:408:171::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 02:21:32 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 02:21:31 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 21:21:29 -0500
Message-Id: <DNFUDKCK6GBJ.1AENEB4X7YUWP@nvidia.com>
From: "Zi Yan" <ziy@nvidia.com>
Subject: Re: [PATCH v3] mm: fix /proc/kpagecgroup oops during large folio
 allocation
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
 <linux-kernel@vger.kernel.org>, "Sashiko" <sashiko-bot@kernel.org>
To: <daejun7.park@samsung.com>, "Andrew Morton" <akpm@linux-foundation.org>
X-Mailer: aerc 0.22.0
References: <20261209-kpagecgroup-alloc-v3-1-980183a117c8@samsung.com>
In-Reply-To: <20261209-kpagecgroup-alloc-v3-1-980183a117c8@samsung.com>
X-ClientProxiedBy: YQ1P288CA0014.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:c01:9e::15) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|LV2PR12MB6013:EE_
X-MS-Office365-Filtering-Correlation-Id: 776260b8-627b-41a0-6196-08df559b23a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|366016|376014|1800799024|23010399003|10067099003|261026140227099003|261102123227099003|261022105027099003|261021123027099003|261009223027099003|261021121427099003|261028144727099003|261026121527099003|56012099006|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	j6s8VASBM7feRWVOHAO0q7J6k4Ftkm2K0hP/e1ri1jEWrh3FjeqohONVHUnPwSUeb+GN5hZUV/SrozWkXhnzUGegQ5eFv2iZJzLG+3wQrBLIndQBGMSoeKYN8e6f/XvyHyPP2KABsf4rZjrLmfKTED35SgQ7dt1DGL0pd5PnrzVENSxp66fqK7BvobVStX/vjxEecoNmUGM7xMec8IsI2L3VOCaIaeBSl2YOsOX4jwbAEAKNsc3upsJuSdIlVrDAulx+XhEfnIcsyCs5JUTpM5gPKIBqt/kHAVC1m5BtBgKSlgljDXbjXh94+ExMx0Yudy+weoRu8z6lqcFYxG/dT+obTvjXi85sqp+iyv/WU+p0xWgDKELFa5d0H/g6b9/HVSmI3eWjv3s3z1Nlm/Q/vqXzkTE5LYgJbde+JuQNAnVwGzZesthksHM83htptyuj2JguAg/8E9uiQHYlSAVlDKW2W7SvfgVVcORFoLqAnYZMAutvrQr2VOPLwZd3Qlhzy/4l9sQEwopbhTjTQ2zk2JnKCuRPDw8MwtHOWtHnmgQKKaaCrj0M0SmJiooRPuk1N9PpJvgL9N9nR3Y+AxDi7t3uSKV0Isa/O+bSY1yG5xy1AtHIuTblXZJ78Zk5BLk1vYU4mR5DhAAPmZwcf7Yc50PMyY29dEHpm+LKu6qDsz0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(376014)(1800799024)(23010399003)(10067099003)(261026140227099003)(261102123227099003)(261022105027099003)(261021123027099003)(261009223027099003)(261021121427099003)(261028144727099003)(261026121527099003)(56012099006)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VHRycTdWY3VSVW1rbVpNOEJjeTJ0eFkrTDlic2RUc1doVk1DUVhtc2FUbm8v?=
 =?utf-8?B?K0tOL0c4bkFTUjJVYzZsR0g4Q3BIZnN0YXpoNkUvRjRyUUdPUWFTU1NEd3pI?=
 =?utf-8?B?SEtHRStvdzVuK3J4ZFBoN3JmWExBb2RTRUVROW1mdVcySmRQOWlPdEUrVHhE?=
 =?utf-8?B?dmdQbGgza1R4OFNFa1F5dWkrTkhFNnV5UXlNNmFSVWNjTWV3WkhIUmkyT0pB?=
 =?utf-8?B?OTRNSTFHRFBHYzV6VWloVWlDQW9NWHBGckVmZGpGNjBIblg3TUxWVUNnbFdi?=
 =?utf-8?B?OFB2R2pwdFEzdnZGZXN1OCtjaUlVOUN0TEU4eWNVMmxhQXNoanhpaE1jY1do?=
 =?utf-8?B?TEtNZ0s1cXVLK2xhdGpwUExPSlBBUDNyeXVIL21aRndqTEl2ZHZULzJ6QkZT?=
 =?utf-8?B?dTFrekhIZVFRNTJscGtKdWhBR3dpYWdiUEt2YmNOSlplbWlvR1N0dyt2NlBJ?=
 =?utf-8?B?aEtyci9OU3FNNXBLaSs4U0R5NXVZelFzYjZiRTZxQnVkeGRHRFYwTE44amx0?=
 =?utf-8?B?MTFsdkxia3M5am0xOVVVMWlsdEg3YUZOb3VJMXliSzBzYWQ3L3o0YitQdTlw?=
 =?utf-8?B?TmFxNENwdzJkby9jTWFHS1YvQWQ1eFl3eXNpdU5KT1hXSklUMkxMVFNIWTZw?=
 =?utf-8?B?MVlLL0xtNWR5QXNhME5oQkdFR1VNSTNVOThRNjI1TXRnTmNzVTJxSEJ1dHBF?=
 =?utf-8?B?ZFh1ZmFKZ1hicUovcndmaWQ3bU5tenFpcFZ4L3lJaEt5dkdYMWh2dUdXbG9a?=
 =?utf-8?B?bXM0SFBaNENYcjgxYWNWN1JMY1MvQ3dER20zaXdaakw0RUlQaEllOTFRT2g3?=
 =?utf-8?B?ZWtZVE80TlphN2ZjaGE0dVJRV1pWZzZHMHZWaVFmTk93N2FUeUgvMUFIZjBE?=
 =?utf-8?B?ZnlxSFNmWUFvMm1vZTIxcEJQYndKMUhZZDA2cGVPWml3dnNYUU1SektEZHgy?=
 =?utf-8?B?aXhLckRNbW1GUTFnUEpKenRmVUNMZXpmNkZSUElkTGEyUXhpU2Y2RWsvdXdp?=
 =?utf-8?B?MlNKeHhjYjl6RFphZGFxdG9hRGJNZ2M4NVRXS2JyZ1QvbzNYUnhNZzdsbitM?=
 =?utf-8?B?VktFeThCdjlxYU0xUU1JTHNCNVBxRmJDWEVMWWlabTlNbnM0Ym15Ry9Qekto?=
 =?utf-8?B?S0pOdmVpOEt2aldtb1pVOE16MWJmQnRtL2VHNW9SWmJpZnBwYm9pT0NDNVVx?=
 =?utf-8?B?SS9Jd2J5ODlodGN4YWhRUGkyTlFXSkpyc2FabzMxVDYrUkFVVjdWa2YyRnVw?=
 =?utf-8?B?RFR3aDNVdjF2ZmorZDY0QWFtNU5aZHhFeWQwTjJpUDJ0YlI0aUhPVW15S3Fv?=
 =?utf-8?B?RThjcHc0UEV3TzNralFvRllpQ1NzK2J3eTFJQ25PakUvbCtaaFJJb2xXN1la?=
 =?utf-8?B?YzJyRjBzUXU2cUlzQXErTk5yK2NIMkIyRnhvcEFqUDArNWxQclBUWkxzNFdU?=
 =?utf-8?B?K1BwYTF6R3dRanN3SW5JenFUNlJLM1J1RU96UTBkREMzYlZOQ1dBU3pyTVlZ?=
 =?utf-8?B?R0tzZVRuTXNremkwaFh1YzhiMFFWc1dBUGVjQVFQNTN4Rk1xQ1pRenpsWmIx?=
 =?utf-8?B?Smxyek42eU5RMUd0dUVMdDI0OHkwRzd5NVNzalk5NUUwV3Arc21BUlM1S05Q?=
 =?utf-8?B?Mkt1bWtzU25SZCsySFloZGdNMXRtNjJPUE9UMHJxV0ozS1FhUjNyTWJkbHVP?=
 =?utf-8?B?QzVsVDVlZzNpT3lvU1R0Ym9Tck5tMjFpSWRiUWtRQ3VBRC9vTmpyWWJvL001?=
 =?utf-8?B?N0dkaFFzN1N5NlpTelBLYXFJdlRtUU9LWkpBNlEwSXRCaUc2TENLbXRMYkRL?=
 =?utf-8?B?M0Zrdm9uaGx6VDdaMDRwNUFLYzE2elpWVjZJcmFTTjgyZkNBRklDR0h3d1V5?=
 =?utf-8?B?OHhnMHEzSWtaamZzbTF4MEtvbExNUG1ndTRSc3F3bWFlRUFIYkdFYTd5enk3?=
 =?utf-8?B?TDZxR1I0YTdEZy9VUlhMNnIrOW1XNzFRNFFEdzJFQjB0QVM0SmtGMEsweGo4?=
 =?utf-8?B?THcyY3p1Lzg3MmlvaXZaSWM0bi9paVUydVFDeHBkajdHK2RSbzZlczNrcnZs?=
 =?utf-8?B?RmNPNVppalA2M2xxSW5yaVpRS1RZd3JKVXhLMXR3bGNaZjY4TnBEVmNldFdp?=
 =?utf-8?B?N0ZwZVZzVXljbGhHMkY3dnRXclFVbjgxR1Z6aVNvaTBleHlCN29Ec2V0UG51?=
 =?utf-8?B?cEdLajQ4RlRKKzBtVGw1Qk9tcUdIL2dHVElPL2ZsVW5OVHQrTXZ5dWZSbzND?=
 =?utf-8?B?aHprQUdvLzRGYm5COGFoZzR0N01TWUNMQVNtR04yRGVNelByb1huMnlDeUpV?=
 =?utf-8?Q?jQXVfTtEI5AuIT9Q1B?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 776260b8-627b-41a0-6196-08df559b23a3
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 02:21:31.7533
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: omikho5bokVEBa5kUW5rNSGsl8+jKTUKOM0ZjOYHoyh4UL63tzP93JkJCTzDlu3/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB6013

On Tue Dec 8, 2026 at 9:08 PM EST, Daejun Park via B4 Relay wrote:
> From: Daejun Park <daejun7.park@samsung.com>
>
> Reading /proc/kpagecgroup can oops when a large folio is allocated at
> the same time. Reading the page_owner debugfs file can oops in the
> same way. Both need root.
>
> page_cgroup_ino() can see a free page as a folio and then load its
> memcg_data after prep_compound_page() made it a first tail page. There
> memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
> objcg pointer.
>
> A PageTail() recheck after the load misses a page that becomes a tail
> and stops being one in between. Instead, decode the loaded value in both
> readers with memcg_data_lockless_objcg(). It returns NULL for every
> value _nr_pages can take. On 64-bit big endian it also returns NULL for
> an objcg at a power of two up to MAX_FOLIO_NR_PAGES << 32. Non-kmem
> folios charged to that objcg then read as uncharged.
>
> Fixes: 4996fc547f5b ("mm: let _folio_nr_pages overlay memcg_data in first=
 tail page")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/f53ea242-be39-4031-b860-f7c4f7b1c11c@=
kernel.org/
> Suggested-by: Zi Yan <ziy@nvidia.com>
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>
> ---
> Tested on x86_64 with KASAN (mm-new): six threads read
> /proc/kpagecgroup at head + 1 of THPs that are faulted in and
> unmapped. Base oopsed in 4 of 4 runs of 300 s, this patch in none
> of 4. With a test-only udelay(200) before the load, base oopsed
> after 0.28 s and this patch ran 300 s, rejecting _nr_pages (0x200)
> 163,294 times. Compile-tested on s390 and i386, not run on big
> endian.
> page_owner and hwpoison injection with a memcg filter were checked
> by code reading only.
>
> The decode is from Zi's reply. He wrote it with an LLM and tested
> it on arm64.
>
> "mm/huge_memory: set memcg_data before a split page leaves the
> folio" and "mm/page_owner: also check PageTail before reading
> memcg_data" are still needed so that a split reports the memcg.
> This patch updates a comment the first one added.
>
> Before v7.1, memcg_data of an LRU folio holds a mem_cgroup pointer,
> so a backport to 6.15 through 7.0 needs a different decode.
>
> Changes in v3:
> - Decode memcg_data in the two readers instead of setting bit 0 of
>   _nr_pages, as Zi suggested.
>
> Changes in v2:
> - Subject and opening paragraph as Andrew suggested; drop Cc: stable.
> ---
>  include/linux/memcontrol.h | 42 ++++++++++++++++++++++++++++++++++++++++=
++
>  include/linux/mm_types.h   | 10 ++++++++++
>  mm/huge_memory.c           |  3 ++-
>  mm/memcontrol.c            |  4 +++-
>  mm/page_owner.c            |  2 +-
>  5 files changed, 58 insertions(+), 3 deletions(-)

LGTM. Thanks.

Reviewed-by: Zi Yan <ziy@nvidia.com>

>
> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index 72a2a385b35..670be1515ce 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h
> @@ -15,6 +15,7 @@
>  #include <linux/hardirq.h>
>  #include <linux/jump_label.h>
>  #include <linux/kernel.h>
> +#include <linux/log2.h>
>  #include <linux/page_counter.h>
>  #include <linux/vmpressure.h>
>  #include <linux/eventfd.h>
> @@ -24,6 +25,7 @@
>  #include <linux/page-flags.h>
>  #include <linux/shrinker.h>
>  #include <linux/irq_work_types.h>
> +#include <asm/byteorder.h>
> =20
>  struct mem_cgroup;
>  struct obj_cgroup;
> @@ -506,6 +508,46 @@ static inline struct mem_cgroup *folio_memcg_check(c=
onst struct folio *folio)
>  	return obj_cgroup_memcg(objcg);
>  }
> =20
> +/* Where folio->_nr_pages sits in the memcg_data word that it overlays *=
/
> +#if defined(CONFIG_64BIT) && defined(__BIG_ENDIAN)
> +#define MEMCG_DATA_NR_PAGES_SHIFT	32
> +#else
> +#define MEMCG_DATA_NR_PAGES_SHIFT	0
> +#endif
> +
> +/**
> + * memcg_data_lockless_objcg - decode memcg_data read without a referenc=
e
> + * @memcg_data: page->memcg_data, read with READ_ONCE()
> + *
> + * A PFN walker that holds no reference can take the first tail page of =
a
> + * large folio for a folio. There memcg_data overlays folio->_nr_pages, =
a
> + * power of two no larger than MAX_FOLIO_NR_PAGES, and the rest of the
> + * word is zero. A recheck after the load does not help: the page can
> + * become a tail page and stop being one again in between.
> + *
> + * So decide from the value: return NULL for such a page count. A real
> + * memcg_data is 0, has MEMCG_DATA_OBJEXTS set, or holds an objcg addres=
s,
> + * which lies above that range on 32-bit and 64-bit little endian. On
> + * 64-bit big endian the count sits in the upper half, and an objcg at a
> + * power of two up to MAX_FOLIO_NR_PAGES << 32 reads as uncharged.

This is a lot of text, but contains the details on why the function
checks memcg_data in this way. Hopefully others can tell if the details
are necessary.

> + *
> + * The caller must hold the RCU read lock while it uses the result.
> + *
> + * Return: the objcg that @memcg_data points to, or NULL.
> + */
> +static inline struct obj_cgroup *
> +memcg_data_lockless_objcg(unsigned long memcg_data)
> +{
> +	if (memcg_data & MEMCG_DATA_OBJEXTS)
> +		return NULL;
> +
> +	if (is_power_of_2(memcg_data) &&
> +	    memcg_data <=3D MAX_FOLIO_NR_PAGES << MEMCG_DATA_NR_PAGES_SHIFT)
> +		return NULL;
> +
> +	return (struct obj_cgroup *)(memcg_data & ~OBJEXTS_FLAGS_MASK);
> +}
> +
>  static inline struct mem_cgroup *get_mem_cgroup_from_objcg(const struct =
obj_cgroup *objcg)
>  {
>  	struct mem_cgroup *memcg;
> diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
> index 4c576e24ce4..f4b9abb514e 100644
> --- a/include/linux/mm_types.h
> +++ b/include/linux/mm_types.h
> @@ -462,6 +462,13 @@ struct folio {
>  			atomic_t _refcount_1;
>  	/* public: */
>  #ifdef NR_PAGES_IN_LARGE_FOLIO
> +			/*
> +			 * Overlays memcg_data, which PFN walkers that hold
> +			 * no reference may read. memcg_data_lockless_objcg()
> +			 * relies on this being 0 or a power of two no larger
> +			 * than MAX_FOLIO_NR_PAGES, and on the rest of that
> +			 * word staying zero.
> +			 */
>  			unsigned int _nr_pages;
>  #endif /* NR_PAGES_IN_LARGE_FOLIO */
>  	/* private: the union with struct page is transitional */
> @@ -524,6 +531,9 @@ FOLIO_MATCH(flags, _flags_1);
>  FOLIO_MATCH(compound_info, _head_1);
>  FOLIO_MATCH(_mapcount, _mapcount_1);
>  FOLIO_MATCH(_refcount, _refcount_1);
> +#ifdef CONFIG_MEMCG
> +FOLIO_MATCH(memcg_data, _nr_pages);
> +#endif
>  #undef FOLIO_MATCH
>  #define FOLIO_MATCH(pg, fl)						\
>  	static_assert(offsetof(struct folio, fl) =3D=3D			\
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 15acb509d3e..15737db4931 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -3860,7 +3860,8 @@ static void __split_folio_to_order(struct folio *fo=
lio, int old_order,
>  		 * clear_compound_head() makes new_folio visible as a folio to
>  		 * lockless, reference-free PFN walkers. In the first tail page,
>  		 * memcg_data overlays folio->_nr_pages. Set it before clearing
> -		 * compound_head so readers cannot mistake _nr_pages for an objcg.
> +		 * compound_head so readers see the folio's memcg rather
> +		 * than no memcg.
>  		 */
>  		new_folio->memcg_data =3D folio->memcg_data;
>  #endif
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 3d040fea074..6a7dd9e11fd 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -375,6 +375,7 @@ struct cgroup_subsys_state *get_mem_cgroup_css_from_f=
olio(const struct folio *fo
>  ino_t page_cgroup_ino(const struct page *page)
>  {
>  	const struct folio *folio;
> +	struct obj_cgroup *objcg;
>  	struct mem_cgroup *memcg;
>  	unsigned long ino =3D 0;
> =20
> @@ -386,7 +387,8 @@ ino_t page_cgroup_ino(const struct page *page)
>  	 * page_folio(). Pairs with smp_wmb() in __split_folio_to_order().
>  	 */
>  	smp_rmb();
> -	memcg =3D folio_memcg_check(folio);
> +	objcg =3D memcg_data_lockless_objcg(READ_ONCE(folio->memcg_data));
> +	memcg =3D obj_cgroup_memcg(objcg);
> =20
>  	while (memcg && !css_is_online(&memcg->css))
>  		memcg =3D parent_mem_cgroup(memcg);
> diff --git a/mm/page_owner.c b/mm/page_owner.c
> index 4c040a06f31..f602691be37 100644
> --- a/mm/page_owner.c
> +++ b/mm/page_owner.c
> @@ -581,7 +581,7 @@ static inline int print_page_owner_memcg(char *kbuf, =
size_t count, int ret,
>  		goto out_unlock;
>  	}
> =20
> -	objcg =3D (void *)(memcg_data & ~OBJEXTS_FLAGS_MASK);
> +	objcg =3D memcg_data_lockless_objcg(memcg_data);
>  	memcg =3D obj_cgroup_memcg(objcg);
>  	if (!memcg)
>  		goto out_unlock;
>
> ---
> base-commit: 322dd7b72d346339df1dbcb3fd48a9842b8fa2a0
> change-id: 20261208-kpagecgroup-alloc-e5db6b5c2f8c
>
> Best regards,




--=20
Best Regards,
Yan, Zi

