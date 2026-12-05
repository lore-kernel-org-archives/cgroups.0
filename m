Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458761;
	b=s2wGpiBRMUJuKBVeFEpS6j7SdkT0xgYZpoQKa22jkoTD6BCoqVgt2fENnX/x+K2zdpqc
	 b3FnFsxJh65AI+yymdZwQps9pX1cSnFQDfzQ68HVEy1yuqohZMarGCi9R+MRJw2uBcZLP
	 3JxTCW91oqdwplcTsgec9iChSIcMmTAZB4fp38pJZJ4RcJdE14sT1hJwDVRxzhDfFVJ+C
	 CeJri5puL/lPcS8C3c6mQNQY2+iHHtcOaOXzgYcMLVIFyxrr+mCuZfQOuQki8FhKnuWfI
	 ZBPvzuq2uRksjXLlyCUEOeMd1TFXjYybxfyqY1QHzOEKK61V/0PAiAUeCzOFlnwxLRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458761;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=XLQPY6AkzsjZRqa3EXbjA+ItG5O/QePSKJq/H2r9hWc=;
	b=LRbSoBLPEKMPUaF52kTg919howMA63qtOf0DCNSwdWCe64HAS/Ni/LJqkIKnUF7DTFE5
	 VsO4uQNM7rrAztuwHE4HQyewE40BDKUhQD1kJ8tmgAawuRS8aywXMqRp89btnlytXGkr8
	 VVhDujcwEDEfD2Ma8+fv03Irlb3bOAIAzLFXfBojYyRcZU5mw4zmTy27EZj33Au1Ae8U4
	 1yCaKDwn6dAzoaGGMBf/mxPn3gbkkG21AIOliQozqxr3ez+ydWV4NWbUb58ffG4goBICQ
	 JfVDUl0oJcP+Xfh9YtJKra8/qqhXP3LR229oafQ7lU7oW0E3dxCt36IQcHeSHwHukJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=kQF+dAUG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.0
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazolkn19011000.outbound.protection.outlook.com [52.103.1.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDD9606A322;
	Sat,  5 Dec 2026 08:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDDD9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=kQF+dAUG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nX9Y8AKnrsUTfCBDC/ZTxua1wuAZ8D25V6SvkDQammTWIbgv5A+SuVgo3gGcDnCvLUgys0JDc8csjJ8e4kP/2ujoIIbiQaFb+w5AGFchCY/0viwXpZgwIygBR1aEh5AWRHAYQwipJRca4V1vgMMjmGTWm8s8ckhiQHo5AzD5CtWayMdYrjFk+1eFfRd7HMsOQJVcv2ywOUJiAL4pSw/0D3myvigoJrBPVVN3cwpPma8T/tDp43sV2TN10JxqdQhpgYr8823mzXbzvuv3UUHQetlWxRKH6vTewjlxdpn+36HSkmNldF/mTqOiH9xPo0OAINgIiiR3nWKQJeLUH0YJeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=XLQPY6AkzsjZRqa3EXbjA+ItG5O/QePSKJq/H2r9hWc=;
 b=pVF2WDoqn21gJfuRUTpRV6VPcffH7ZOL+wPYik91VYiM5ts9agn4nWLXappTPJa/rsv7iX0mn+Ocu16Q3yTje5C5jjCcyBKtmC/2o0nsfSH10QJkMLz4xp8PxdhRh7Axqh6+dpKpxoOxJYowkNIcazFGZMXjie/JulrQo8gieFVcxeokI8g6trz2UvUO7GawvGIKmeUW9U525gdeI3dLgtEm4ygOjS4c1+eq7m1ns8xbQngmm9Q+ovAQii0v7Cyddas0E39I7wE3x1LFu+s+8bSQ+XLdv35DCQkvAq1NhYU0ac+SsGM3aBldu2IZaP62LTTPJK+QdZILcuUaQax7sg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XLQPY6AkzsjZRqa3EXbjA+ItG5O/QePSKJq/H2r9hWc=;
 b=kQF+dAUGKWBNBculyyXU5TSZlEMNVUlarCoXWm+MJztiBRGWU0usUeowjF5usSTSlQWW3FkUt1dccjtyL3V1xetQ6KG2+Pfjw7dbv0Pj1NAWolYAPYSgD4Lc6lw11VKQ0Z78Xmk0kZ8oyN9jpz+5cQgkw5X/tch8F+XUKs7cRrTycqr8pjdCDZbJPLcR2yN+TRfwCXrVhekpBujP9XJMs/JwjlF+CM1M+ahh9FhpdWM9sDlqErMlzl/m92eMqjakt9R10Kfq6ec8rUXaXAzldjVlvK8jk5S3LPHapLEY0GfkcIMDc/sg3mFWxSk/LJPULMG6QNRO5HS+6G+vKJwHtw==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by PH0PR05MB999497.namprd05.prod.outlook.com (2603:10b6:510:11b::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:19:18 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.010; Sat, 5 Dec 2026
 08:19:18 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: "netdev@vger.kernel.org" <netdev@vger.kernel.org>
CC: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, Simon Horman <horms@kernel.org>, Binbin Deng
	<18983559317@163.com>, Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko
	<mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt
	<shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
	"cgroups@vger.kernel.org" <cgroups@vger.kernel.org>, "linux-mm@kvack.org"
	<linux-mm@kvack.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH net-next v2 2/3] net: multicast: account socket memberships
 and source lists to memcg
Thread-Topic: [PATCH net-next v2 2/3] net: multicast: account socket
 memberships and source lists to memcg
Thread-Index: AQHdhJFS8DV8Ksb8LE+vIcIGKCNZrQ==
Date: Sat, 5 Dec 2026 08:19:18 +0000
Message-ID: <20261205081916.2230062-1-x-professor@outlook.com>
References: <20261205081856.2229881-1-x-professor@outlook.com>
In-Reply-To: <20261205081856.2229881-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|PH0PR05MB999497:EE_
x-ms-office365-filtering-correlation-id: 769e5d39-503f-4383-ac79-08df52a874fe
x-microsoft-antispam:
 BCL:0;ARA:14566002|41001999006|21061999006|11091999009|51005399006|12121999013|24121999003|22091999003|15080799012|24021099003|10092599007|31061999003|19110799012|8060799015|8062599012|4140399003|38102599003|25010399006|102099032|3412199025|440099028|40105399003|26121999007;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?0U8p9lEWH9KLUlLCe/AgLFRkORGMLigUgfUKYp/5wYNeWWu13OHzll+54M?=
 =?iso-8859-1?Q?JQS+ku0Tf8qN3RW1RtEtrcBCyPDI9sWdYXbIKLdJKnfMFgjqc3PZ0y/T2O?=
 =?iso-8859-1?Q?00xl1PWWxsx/KxUKUL7EWg0A4Q4op62XZT1Y08lfwQt4dxXInxlNAn5jYB?=
 =?iso-8859-1?Q?c+k/BsieoopxDJKJIHBoPr45wIxRmqBRgtN4cjiSskA6ZSmLu1HSdNqEqI?=
 =?iso-8859-1?Q?BEVDGkbmCEQA6yDt++HlCrGO3opYAm8w6SMFduygXSi5kUQBd7su8UU0jx?=
 =?iso-8859-1?Q?WfIyPZ+z9f8NznnyDg/lgg9P4G7prIV4ukraDDmh7d+sOBodJmgFPJVW1M?=
 =?iso-8859-1?Q?2Ja97uDJ85UchGzeNsXOzSipeIwht/rJycT8Tx1bl5H6Yk48P4Td1PD05z?=
 =?iso-8859-1?Q?OVKJWRjk1tEYDhKx5ZdIlbKUnusVgCji+YE8nDZRYrcOWLvBrrNLcFj58I?=
 =?iso-8859-1?Q?eQpUpTLUtqQata7Hgyg0r4ZbKwik4Ln8hQc5rqNfmRt+yaBT/OvR6g1m7q?=
 =?iso-8859-1?Q?WLaihr8IfJU+1IsD/fwh5Z8g4k7MEmnK0hLMjjudsG58PAWTyjJ/NRSwPq?=
 =?iso-8859-1?Q?xfHl4W5xpTjjXZdoZl9kH6mSm5Uz+S27H3zu1V4AhDE+DoGm3vKCQpt5sG?=
 =?iso-8859-1?Q?hu6AB58L3SaU2/C1vouWbUs1O0AIS/AWPSbPEdDd5mU8NIcC7oNq/Q+Xxq?=
 =?iso-8859-1?Q?6D63+GGHqSbaPlMvcEOH1mc1yTK2kMh35R9YfZ1k96HzvaGIvQhRKYNcIr?=
 =?iso-8859-1?Q?fxQFBtIOl6JFSWqONih2H+rBjVkYJIJOzA+j7Ej8O9E8mBnbBf1/dujFeC?=
 =?iso-8859-1?Q?1E4/nZ09TjlrGrva4ec6h5ayksgJtODMqr4oZwWLVC2+pxuiKCKolVshx9?=
 =?iso-8859-1?Q?I3YCWmLvfJ63g/xZyq+Y3SrKCOgY3Cm8S93+GWyEiPQnNFgAdi+LSQhNsJ?=
 =?iso-8859-1?Q?NgtypF4gQ3QFCyJVO9qLuHDpvQb2Vc2SYZeCkOp7spbndyqYys1XNapmT2?=
 =?iso-8859-1?Q?w+ATCQhKibke7UR8XuyXPD9Psbl8r8NbbqgSpeiAOkiO7E0/2ml2uEgwai?=
 =?iso-8859-1?Q?ZpUX/xePAQK/ZIrBlXJXMc1HVBFN1lcB4RMK6rPwbqY5Ai5Ty+yQnyW1sm?=
 =?iso-8859-1?Q?yjunoiX46InNwFd+NEkz4JUl7g6a6+1/+vFfVn6xny4Da3NZz41LyzsAeR?=
 =?iso-8859-1?Q?rlovq/WdbBChnwBF7EeyXdNCWPmuf6lxFObXiOc7UAEBzv4DuhEIQJ3eh9?=
 =?iso-8859-1?Q?5EXZBH8gT607kD0F14fj+UyQRPWFt+Ui8Y5Rkbn3c=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?BIW4jOPPZQK0R+3It9WODMF0pv0j7BGHSe9/beQlb0YUUjAQrvaX32LwHc?=
 =?iso-8859-1?Q?hA7tVUVeCslO5ZcXuyz6C9L+H+/uUMSTSlcL4dTob0rxVwkwsOfXyHmPr3?=
 =?iso-8859-1?Q?gtQ0eDkh3RqYVPqw1RyfF2NPx9MWd95lECgPmOKTD1cZUiGhQ6ccvSD8kJ?=
 =?iso-8859-1?Q?PbCA1A+skSr9EmElk5WabwMyYa9KxsxOnWMshzv2GsUnfhkZMLrm746aka?=
 =?iso-8859-1?Q?v/NCOS+vYTwnJtgaqyeNaxQpWB/1YshTxTcusApnwVPk17Yp6vPcvvQ+6z?=
 =?iso-8859-1?Q?g6gsBP7aXEcfHHTjvdw1X2ZIl0xrJ01Vra/iAy6FrRZCGGwt7fUCsrdeQ1?=
 =?iso-8859-1?Q?5rRde3YShRKRv5NXqPuVJLC2pAHqOHcYhPWDVnNS1xQRZf+2ETBWCejxSc?=
 =?iso-8859-1?Q?vrjttKp/oqMNklt5Ud+8iqDb/4C/LnLIs+gtWoltnTWnrvHw/B6Me5Xf6D?=
 =?iso-8859-1?Q?lyfSaULf18X7gQrJnvrTSXFwgQNTwriOJW5D32ICrxUS75yMkAfjkFhAZL?=
 =?iso-8859-1?Q?jgoupyfgCSxAK69PCsaAuTZpz8oyt0fDI1VsCnuim618wgOEa/p3sS3lqx?=
 =?iso-8859-1?Q?8xCno7Hu24Far4NlEhTN6ge/oWgI3cCYaZFeTdYRhxiiHvYx/f4xMGkauy?=
 =?iso-8859-1?Q?eo1rpKYflssn+ByW/osGsGWWh1eIDkcwUR1WetQtpA+mvAFWvebwArwy5b?=
 =?iso-8859-1?Q?iVsNU1d+DSGJFeL4G03D31qjLRYLF5oN2NESdTE3Xubwq3IimqZTKUV8Um?=
 =?iso-8859-1?Q?D/H7oE0irkK2Rk2Vr9VK47HsNaql2q21B9NXO7+ml5l6HkDCPouzeatJJM?=
 =?iso-8859-1?Q?NjX6PdH6eitZYQmMYrK3GH6vUIZb1IlZmlDhKRr6sOp3ZVuyIoLcYvJbay?=
 =?iso-8859-1?Q?90cPtdhItsKpw+3hD5k/erYg7oDbR3dGbayLSHR8QJsu2TUe8o4T0Px73g?=
 =?iso-8859-1?Q?zBY+Bv4wZj679QxieoLBZRAAkvFWCPxyCkkVcidAS4vDgjVEAcLrH6OQlQ?=
 =?iso-8859-1?Q?G4CyYTNmeRSVyHlv+OoVyRJijI/4Zt1A7E6YonicgZlTWXDmy4hrZsZlkv?=
 =?iso-8859-1?Q?VeSHmgkXXawsEkbkSZBsA4VB+3lF/SmRxn1f6mrNKFsGxfvZMZGl/lqlqL?=
 =?iso-8859-1?Q?CpKdzL2l0MhVjdq+kU2U25Ro2ml7Vbcb9JAzgR6bPODzQZ7mkuCivh4mQJ?=
 =?iso-8859-1?Q?is93g0a2UyHRE72GSZLHjcRPq2ZwhuoNeLtfv+kgc4XD1lYLfUZEgJWJA9?=
 =?iso-8859-1?Q?QLK4AvRydVSDXJLwCD2rOpsk+fDUHYA+XcTx/LVQIO2piCVIgINgR4Ck4m?=
 =?iso-8859-1?Q?+ghWvqwKwbHjDUmdhLoR2FPwHGaFHvauKvl/1fj/CaPffv1SzmUKGsErL1?=
 =?iso-8859-1?Q?n5w94HbTM2bp5Thk9zzGuZsrnxJ9BiR1OIvb+A3S26vsnRN0PYY8x+2OBW?=
 =?iso-8859-1?Q?PP1X9t1VrIOqzb8p?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN6PR05MB3281.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 769e5d39-503f-4383-ac79-08df52a874fe
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 08:19:18.0616
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR05MB999497

The IPv4 and IPv6 multicast memberships of a socket and their source=0A=
filter lists are allocated with sock_kmalloc().  It limits them with=0A=
the socket's optmem_max budget, but does not charge them to the memory=0A=
cgroup.  IPv6 has no other limit on the number of memberships, so an=0A=
unprivileged task can keep up to optmem_max (128 KiB by default) of=0A=
them per socket outside its memory.max limit.=0A=
=0A=
Use GFP_KERNEL_ACCOUNT for these allocations.=0A=
=0A=
sock_kmalloc() itself is left alone: it also serves short-lived=0A=
buffers, such as control messages in sendmsg(), and allocations made=0A=
in softirq context.  Other long-lived sock_kmalloc() users, such as=0A=
TCP-MD5 and TCP-AO keys, IPv6 anycast memberships and IPv6 extension=0A=
header options, are not changed here.=0A=
=0A=
The device records that the same joins create are handled in the next=0A=
patch, which also has the measurements.=0A=
=0A=
Signed-off-by: Yingjie Wang <x-professor@outlook.com>=0A=
---=0A=
 net/ipv4/igmp.c  | 6 +++---=0A=
 net/ipv6/mcast.c | 9 +++++----=0A=
 2 files changed, 8 insertions(+), 7 deletions(-)=0A=
=0A=
diff --git a/net/ipv4/igmp.c b/net/ipv4/igmp.c=0A=
index 446c49db1adf..1ed7192e7cd6 100644=0A=
--- a/net/ipv4/igmp.c=0A=
+++ b/net/ipv4/igmp.c=0A=
@@ -2388,7 +2388,7 @@ static int __ip_mc_join_group(struct sock *sk, struct=
 ip_mreqn *imr,=0A=
 	err =3D -ENOBUFS;=0A=
 	if (count >=3D READ_ONCE(net->ipv4.sysctl_igmp_max_memberships))=0A=
 		goto done;=0A=
-	iml =3D sock_kmalloc(sk, sizeof(*iml), GFP_KERNEL);=0A=
+	iml =3D sock_kmalloc(sk, sizeof(*iml), GFP_KERNEL_ACCOUNT);=0A=
 	if (!iml)=0A=
 		goto done;=0A=
 =0A=
@@ -2587,7 +2587,7 @@ int ip_mc_source(int add, int omode, struct sock *sk,=
 struct=0A=
 		if (psl)=0A=
 			count +=3D psl->sl_max;=0A=
 		newpsl =3D sock_kmalloc(sk, struct_size(newpsl, sl_addr, count),=0A=
-				      GFP_KERNEL);=0A=
+				      GFP_KERNEL_ACCOUNT);=0A=
 		if (!newpsl) {=0A=
 			err =3D -ENOBUFS;=0A=
 			goto done;=0A=
@@ -2691,7 +2691,7 @@ int ip_mc_msfilter(struct sock *sk, struct ip_msfilte=
r *msf, int ifindex)=0A=
 	if (msf->imsf_numsrc) {=0A=
 		newpsl =3D sock_kmalloc(sk, struct_size(newpsl, sl_addr,=0A=
 						      msf->imsf_numsrc),=0A=
-				      GFP_KERNEL);=0A=
+				      GFP_KERNEL_ACCOUNT);=0A=
 		if (!newpsl) {=0A=
 			err =3D -ENOBUFS;=0A=
 			goto done;=0A=
diff --git a/net/ipv6/mcast.c b/net/ipv6/mcast.c=0A=
index da456f006f85..a9f2e474fad0 100644=0A=
--- a/net/ipv6/mcast.c=0A=
+++ b/net/ipv6/mcast.c=0A=
@@ -213,7 +213,8 @@ static int __ipv6_sock_mc_join(struct sock *sk, int ifi=
ndex,=0A=
 			return -EADDRINUSE;=0A=
 	}=0A=
 =0A=
-	mc_lst =3D sock_kmalloc(sk, sizeof(struct ipv6_mc_socklist), GFP_KERNEL);=
=0A=
+	mc_lst =3D sock_kmalloc(sk, sizeof(struct ipv6_mc_socklist),=0A=
+			      GFP_KERNEL_ACCOUNT);=0A=
 	if (!mc_lst)=0A=
 		return -ENOMEM;=0A=
 =0A=
@@ -427,7 +428,7 @@ int ip6_mc_source(int add, int omode, struct sock *sk,=
=0A=
 		} else {=0A=
 			newpsl =3D sock_kmalloc(sk, struct_size(newpsl, sl_addr,=0A=
 							      psl->sl_count - 1),=0A=
-					      GFP_KERNEL);=0A=
+					      GFP_KERNEL_ACCOUNT);=0A=
 			if (!newpsl) {=0A=
 				atomic_add(struct_size(psl, sl_addr, psl->sl_max),=0A=
 					   &sk->sk_omem_alloc);=0A=
@@ -465,7 +466,7 @@ int ip6_mc_source(int add, int omode, struct sock *sk,=
=0A=
 =0A=
 	i =3D psl ? psl->sl_count + 1 : 1;=0A=
 	newpsl =3D sock_kmalloc(sk, struct_size(newpsl, sl_addr, i),=0A=
-			      GFP_KERNEL);=0A=
+			      GFP_KERNEL_ACCOUNT);=0A=
 	if (!newpsl) {=0A=
 		err =3D -ENOBUFS;=0A=
 		goto done;=0A=
@@ -559,7 +560,7 @@ int ip6_mc_msfilter(struct sock *sk, struct group_filte=
r *gsf,=0A=
 	if (gsf->gf_numsrc) {=0A=
 		newpsl =3D sock_kmalloc(sk, struct_size(newpsl, sl_addr,=0A=
 						      gsf->gf_numsrc),=0A=
-				      GFP_KERNEL);=0A=
+				      GFP_KERNEL_ACCOUNT);=0A=
 		if (!newpsl) {=0A=
 			err =3D -ENOBUFS;=0A=
 			goto done;=0A=
-- =0A=
2.43.0=0A=
=0A=
