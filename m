Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458770;
	b=godnYbRPqkH5ghMnc73+GMrHoqfc5PTPZRF2FuaLF07SW1jVkvUHKXsQy5JS568Ig0tI
	 3ifQsMeD6qXrcEImXdDUQFvjqVJmpXE1gFhKFXulo+PTuZ65b53KodgJnK7UDXoS463hJ
	 N7quIbt3J3zHJYzYjHaKJ0ez2DIqkndg/fywqhVWa9cf01JPSzcV+C4f+rnPGEX1/B3aM
	 nZ1keh3QuRglm00Igh/HKUS8QclG07DpB0c/Bj+c3H+WxVrjTME8U51Drz6edamjt37k8
	 G6xJQ6H31gdspMSbTtwWQJnWoLUwSfwOc0BLneTxLqX3lJWC8LbI9GSM4ohVocqYj7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458770;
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
	bh=gZfjJGCpSRgjc/CUErdrP2YEignOwZVLqUg4wpTdtZ4=;
	b=Wo/Qk9gXyUBmNeqb6cXPuHtQfU1dfp/iZYvw30OCk9BkQYP3/oqMxplwPt7kMTFCClVl
	 OHk5TlxaeswtDFNokuSKpXz5i0Mz9Fzf/t8O4IUBcC/XfdCnUA7dUtLfFJRvcUyjUxm8L
	 l089JN9ngA+nuoJ2UWRp4I2MHaUaszHa7DLyNM9wlyqXt57DIYf0TRdqglpP50+5qlQZH
	 9kZAUWv7mP3xdc8wFnurH3YDSH3qYHNgXas8cGn8dR3KyJKF5/gqHNls8HtOwjlx52Qd4
	 3ibJUX+uqMyqlkSVjrp0Hlp4SWZXn+k+D7bDznJ3Qo/yX2MOoN1rKYXetFpvjsi/+fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=mWKjlPEE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.23
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazolkn19010023.outbound.protection.outlook.com [52.103.2.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E29606A332;
	Sat,  5 Dec 2026 08:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E29606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=mWKjlPEE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HcuipvuPJf/5qa4Tp0YTItKoGi4k2/Sd+9pt6ZC/+NaxGLQEYUrovPyz/8F9pevPhG0kYdPr6xtNAB23giFb3eQa6fg36QhjNUmg6j/ctlaEKzjZohkA96znJBXY6Za0VrBcb5YBkqTKsVaR29aKhAadG/2WLxH7gKKTKUFfyVEnaRtsL39XL8A7Om7kUPjCZzqcDpWR/SMuVlc380ISJgiBZeAZBKiBC8KJpSyesM+9Qs4x30/DbDgjArCiP/vxn9PAFlAJw4hlC3aYdDq/j/NnNqk7tHtPlHFZRlFyrtZ5E9TFnhbuZYoYueXTeYLXqBeFs3Fx3vt656tCdOVqCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=gZfjJGCpSRgjc/CUErdrP2YEignOwZVLqUg4wpTdtZ4=;
 b=iRFsspw7wdCvnamrT6DcgNWh6JhQ4UmBHS0vTfYb3JigEBWonbDtIH5Nk/OsEDGPOo2fgoYXdRSSwpa61k18+vwRnKsOJayygP5QwnaK5NZbKrkB2AqA7f0jPt49/BWEYMx2UiqZ8O0/k/U3/KS+Y+NBvnpQ+5nG9HgRRCaPWsQY2YNk/BA5eu0WWuKMuB0e0mrh0oc3nspfR6nRhLNaIdBRJaxq8q77rS63wsGAwq6kOOJCOxX8lCSTldnhCRRTCH7tyEpd7259AmJ+2zDRjmS7Edo8WG5pbDNgbL3Cg3MXKzQQwSRvyh84/Tvp6Ew7baqp9fBKHiVImpMebjvVrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gZfjJGCpSRgjc/CUErdrP2YEignOwZVLqUg4wpTdtZ4=;
 b=mWKjlPEETcbR3qKFXG6RxL91zG6ggx+M+Jm3uvYLRTdfAKTPLAr4F9gTaRoo1xtR+2qzH3P75e6dmTOE7D3PeSyWWOPSZAVGQrUn/p3TcJwq/Xr7NiuHmPDO6der5G6zhF8wIZ7P0nx3gbuUctaPzrXoH+vDQqWMhLpH9Uspq7IT6d+RFZQM38Bt5j+p0c01e8qfw1ed6TMdtfXiDoswOJaaryhIcm6j6pMjZ+6hP9UuWYoXFbowC2PIOMeDa7QgemPCxEV7Pg4xjWdY5NXtQcFb1rxzAWU7FDTJwwRu5AJT6SnTsaL6mC86NFDJrWGN9qVBZUTiXw7e/QRjwVxwUQ==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by PH0PR05MB999497.namprd05.prod.outlook.com (2603:10b6:510:11b::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:19:27 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.010; Sat, 5 Dec 2026
 08:19:27 +0000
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
Subject: [PATCH net-next v2 3/3] net: multicast: account device records
 created by sockets to memcg
Thread-Topic: [PATCH net-next v2 3/3] net: multicast: account device records
 created by sockets to memcg
Thread-Index: AQHdhJFYFw2pwKHnR0qT5f7iI6n/5g==
Date: Sat, 5 Dec 2026 08:19:27 +0000
Message-ID: <20261205081925.2230129-1-x-professor@outlook.com>
References: <20261205081856.2229881-1-x-professor@outlook.com>
In-Reply-To: <20261205081856.2229881-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|PH0PR05MB999497:EE_
x-ms-office365-filtering-correlation-id: 7e742da3-71b5-454c-ec29-08df52a87aa2
x-microsoft-antispam:
 BCL:0;ARA:14566002|41001999006|21061999006|11091999009|51005399006|12121999013|24121999003|22091999003|15080799012|24021099003|16051099003|10092599007|31061999003|19110799012|8060799015|8062599012|4140399003|38102599003|25010399006|102099032|3412199025|440099028|40105399003|26121999007;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?FE4TPhwBH7AJ7MOHSMh9RcRS7nU4C6BNT/i8iTQTsHyTdxz4ylBCbyfbbg?=
 =?iso-8859-1?Q?7WQnGlpVQnECiJ2uzl40vNRc9+fg3tqkhckRrPG3qR5RepP/1KQ1syz1P3?=
 =?iso-8859-1?Q?LpwDawctviCwcECKwpJPx3ePxiRHCms0zZqRxo2RPFmjinFaAMHpfLj2TY?=
 =?iso-8859-1?Q?9jL98JdU0Kx0Y91RgpoxnIqRCBV+eBqs1DbOEg7r1YhoH0oeldGsEMde0G?=
 =?iso-8859-1?Q?+CAklCoepOIB1QSIS9n+7C2VzkgXimhHEa6nAMQOTMUNUSQIeRXt6GudCs?=
 =?iso-8859-1?Q?QGLcvRA+jNHs9l+sXUDQ9vu/8oqP7wXn2Vh5Fw3n+sAeSbbsXNPams5AuF?=
 =?iso-8859-1?Q?qiaNEJZLKyiVRPNjijKznNOaSZKm8B12XqfkRFooslGN7MIE28pX6IDKAP?=
 =?iso-8859-1?Q?D7x8wYzeG/HBLW55fYwo+ZTBiIXAl3oUXEtmYKmoh2O20Fth2zDXWZyd2a?=
 =?iso-8859-1?Q?oTY8s9v6HVqrjsAks5L3BJ3vK6g6eZd+hIIOoi2TtM7c6V3ZjQp33Hsd1R?=
 =?iso-8859-1?Q?nTgNDuN64gIzHKXIohO4SQVFvC4NeTDXNv2L0aRw6IHQq6LIeXDx7wtiG+?=
 =?iso-8859-1?Q?HEj1tAJhBX3brehCfATr1vDiD8bPZV8E3msEqzRrguP4v6VU31GipfEpQF?=
 =?iso-8859-1?Q?LF06pxvfK3Hu1sPce7XgIPyF8dk8sDw1I03cxzUKOAEH0bM2LQjMR8gvfZ?=
 =?iso-8859-1?Q?Tfl/QFqSiglCykvbnNJwQ965xW91t0Vu1CX25cN80SCsoMGNp/1kXGttlP?=
 =?iso-8859-1?Q?e44PG4KqtEldy6loDfO+CfiF2rn/yASMZIimS023sEm227O4v2JRzEPZMn?=
 =?iso-8859-1?Q?M8pDX/Eo23aF2XX+ZgZemCzODDsCgn1Zudj7g3gjsf8W2M2brazhDfYQTA?=
 =?iso-8859-1?Q?OC8I53p258FuRDo53NbrwgVWEhXbTFt4Ut5/emYZijvMSzBHx6CWmckbhv?=
 =?iso-8859-1?Q?+FvwtEDJvOJORh+Dt6xRPb+/Tiw8Wbw1hWg4qhgS3iz1SNX36MNI5rCcdC?=
 =?iso-8859-1?Q?c9hpzLKLhEZsnjn7YFtWjAlD1VPZCm0bPxc742b8D/wgdGmTc4ltyh+fO5?=
 =?iso-8859-1?Q?yT2KAfTAc7GOLFWVyMYgxyPnSb4C0G69bqMgtc+ygR4D4Xk+ZMNO8ueyKf?=
 =?iso-8859-1?Q?wkfNoptmzSzEDDwWxv59bYgXV5DIjoTkPdMdjm9Q36neKriJ+EFNN2Jn4z?=
 =?iso-8859-1?Q?W3hJ9c1BggLbbR2vGczm8bnOMqVLKi6q93AQe9DpNVH3ZS1QuianNy24+O?=
 =?iso-8859-1?Q?R9JYl9EFZYiwsej/FQoAB3e3MC2CegrJsO5PQYtUlfCMJDI1+oBE1DOinL?=
 =?iso-8859-1?Q?LrRl?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?3rxKo0jwbkEXR3x1/Gb1JvDR6pedZKoY3oQ3s1t0AEguIe2kvXJU/aBbBl?=
 =?iso-8859-1?Q?aw7ztiKuoZ0itdKx9nGL2XsIgSwsFwxJ3HkIX3OomvD2WOyVE62QEaWsRY?=
 =?iso-8859-1?Q?kc2DT/t1LeQTtSFGczXhpG4JC2zgc3YAhVoJTEElSrOKI8m5HBiR+1+zOS?=
 =?iso-8859-1?Q?wG0bmEydPiXo6/HG1tmmQas4PmSm1OwPfA7qAHSh8WzLDCDHLTAT/uqkMd?=
 =?iso-8859-1?Q?1BeB3Fa+dtyFsWQid04t7CSBMfXhdO0KnR7i7LxIfctC6ThnGtWpynYNUF?=
 =?iso-8859-1?Q?WxE1r92aselCuKktLnMgXvgRwrRTW6Xmz73cxlYxVribcw1+MO9/Mwfz49?=
 =?iso-8859-1?Q?oyReoxu0YsZ8HmhIGYkQ2lD5zPEUVik1VIqk0bKnJ8gu0wfEvoI1AHp2Rj?=
 =?iso-8859-1?Q?oQR2Y25KC4/djhfbYUpg1yAeI1CQal1T6gsVyUYCiX5XVtEsJn7zBOe5cx?=
 =?iso-8859-1?Q?rbw4hYti61FcpLPq+MATA0+7F5L9q1aH6fg0h0gy06YlShNQqTFClRIZvY?=
 =?iso-8859-1?Q?0exfDpb/niOCHk1YhHslEMS/tWnZSohBIKFFnFYmSiIu6+CVyOEwL0VDb2?=
 =?iso-8859-1?Q?K8trzWqoBojVxle/w6ZZ6fzz3sGJF3ckV64p0QTwbazFS1O+5JanT3CNWL?=
 =?iso-8859-1?Q?VSZWu57pnkoJsbVEs0HpiXDD8m8kPvWZSrcvX+NQEoOTQccQJ0e8oHfpRL?=
 =?iso-8859-1?Q?hI3YppK7/5vfIW72uqt6LGI+kJBYbAdtMJvfVDIMPlU0AG2qJ4pLEcnnYb?=
 =?iso-8859-1?Q?hGtRCBISwij3QkcQM5/5y5clheiCjtd+Uab9GKKyTGhpa3kHfa0SifdfRW?=
 =?iso-8859-1?Q?LrnqxEFXsuBOaQk4OYO7Kptqv2nDm4TemgQs/8VWEY0OEcMQaTxTCduhUp?=
 =?iso-8859-1?Q?4nJS2pjRaDFc9MCDH1FrnCjfE1//TZMUq0ERZLNWw57MafVBx3WBUgSqnN?=
 =?iso-8859-1?Q?K45fMoKB1vVwagptNer8fdqLxEkJVJ2rluJ+2jazXsefa5l25y4hyQJXTb?=
 =?iso-8859-1?Q?eikAuLmhLtTqs8EA/2hXYeaRpxBZX7suRTRvxpAMxN9RPWmC+IZ6mKtpFB?=
 =?iso-8859-1?Q?DbQn3Fd2y4zkOi6VLRCywegu5PZRVarGph3C5dcbZ0iJ8ShGld+A6Hf1T6?=
 =?iso-8859-1?Q?BmfWfTgUOtPic7CCKdcE6fqM4fMBrngvRtPLEqDIJx3WJR7WJXSKUT/j1Q?=
 =?iso-8859-1?Q?DpTNQfRVwLg9XC+2yIFPLQKkWvFwh9XHWzsEL7iqpigOb0qrrLWFyDeCOQ?=
 =?iso-8859-1?Q?SEicmv6vSMyHQxFuxeZAUKQueG8bfbDFaWgBCBY051TPAgvyFNvZzf8xca?=
 =?iso-8859-1?Q?41YRKO2Utmv8RHrwpQnXbioArz4/SFWzfpL+QXqO1idv/BXU/MKM7mAhGp?=
 =?iso-8859-1?Q?IaVKNg4tM/keD903VIR2jxjIR2f7eAJLIqZDzigjtjSrM3y+0XApjiXrUz?=
 =?iso-8859-1?Q?W4vnYI9bdnbo8/oK?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e742da3-71b5-454c-ec29-08df52a87aa2
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 08:19:27.5048
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR05MB999497

Socket joins, source filters and leaves also create device records:=0A=
IPv4 and IPv6 group records, their source entries, and records of=0A=
deleted groups and sources, which are kept until the state change=0A=
reports for them have been sent.  None of them are charged to the=0A=
memory cgroup.  Every group a socket joins can pin a group record, and=0A=
an unprivileged IPv6 socket can join thousands of groups.=0A=
=0A=
In a QEMU guest, an unprivileged user with default sysctls joined=0A=
58,500 IPv6 groups from 25 sockets on one interface; slab grew by about=0A=
40 MiB while the user's cgroup was charged less than 2 MiB.  About=0A=
19 MiB of that were group and membership records; most of the rest=0A=
were link-layer address entries, see below.  In a user and network=0A=
namespace, loops that join and leave distinct IPv4 or IPv6 groups kept=0A=
up to about 14 or 17 MiB of deleted group records at a time, also=0A=
uncharged.=0A=
=0A=
Charge these records when a socket operation creates them:=0A=
=0A=
 - IPv4: ____ip_mc_inc_group() returns an error now, so that a socket=0A=
   join fails with ENOBUFS when the group record cannot be allocated,=0A=
   instead of leaving a membership without a device entry.  Socket=0A=
   leaves and closes pass GFP_KERNEL_ACCOUNT down to the deleted group=0A=
   record.  Source entries and deleted source records keep GFP_ATOMIC,=0A=
   which they need under the group's spinlock, and add __GFP_ACCOUNT.=0A=
   GFP_ATOMIC includes __GFP_HIGH, so these charges are forced and can=0A=
   leave memory.current above memory.max for a while.=0A=
 - IPv6: mca_alloc() and mld_add_delrec() take the gfp flags from their=0A=
   callers, as igmpv3_add_delrec() does for IPv4.  Socket joins and=0A=
   leaves pass GFP_KERNEL_ACCOUNT; address configuration, ndisc, the=0A=
   bridge and link events keep GFP_KERNEL.  Source entries and deleted=0A=
   source records use GFP_KERNEL_ACCOUNT.=0A=
=0A=
Source entries only exist for socket source filters and are charged to=0A=
the task that changes the filter.  A record is charged to the task that=0A=
creates it, even if other sockets share it later, and a group created=0A=
by address configuration stays uncharged when a socket joins it.  A=0A=
deleted record that cannot be charged is not created, as already=0A=
happens when its allocation fails, and its state change report is then=0A=
not sent.  Link-layer addresses added with dev_mc_add(), and the copies=0A=
of them that the rx mode work keeps, are not charged.=0A=
=0A=
Signed-off-by: Yingjie Wang <x-professor@outlook.com>=0A=
---=0A=
With memory.max set to 16 MiB, the IPv6 joins above, IPv4 joins and=0A=
IPv4 source filters in a user and network namespace with raised=0A=
multicast limits, and the join/leave loops ran on the base kernel=0A=
without a memory.max event; with this change the memcg OOM killer=0A=
stopped all of them.  The IPv4 source filters reached a memory.peak of=0A=
about 28 MiB because of the forced charges.=0A=
=0A=
 include/net/addrconf.h |  3 ++-=0A=
 net/ipv4/igmp.c        | 34 +++++++++++++++----------=0A=
 net/ipv6/addrconf.c    |  2 +-=0A=
 net/ipv6/mcast.c       | 58 ++++++++++++++++++++++++------------------=0A=
 4 files changed, 57 insertions(+), 40 deletions(-)=0A=
=0A=
diff --git a/include/net/addrconf.h b/include/net/addrconf.h=0A=
index 0ec4db881404..5be6f30e8877 100644=0A=
--- a/include/net/addrconf.h=0A=
+++ b/include/net/addrconf.h=0A=
@@ -273,7 +273,8 @@ bool inet6_mc_check(const struct sock *sk, const struct=
 in6_addr *mc_addr,=0A=
 		    const struct in6_addr *src_addr);=0A=
 =0A=
 int ipv6_dev_mc_inc(struct net_device *dev, const struct in6_addr *addr);=
=0A=
-int __ipv6_dev_mc_dec(struct inet6_dev *idev, const struct in6_addr *addr)=
;=0A=
+int __ipv6_dev_mc_dec(struct inet6_dev *idev, const struct in6_addr *addr,=
=0A=
+		      gfp_t gfp);=0A=
 int ipv6_dev_mc_dec(struct net_device *dev, const struct in6_addr *addr);=
=0A=
 void ipv6_mc_up(struct inet6_dev *idev);=0A=
 void ipv6_mc_down(struct inet6_dev *idev);=0A=
diff --git a/net/ipv4/igmp.c b/net/ipv4/igmp.c=0A=
index 1ed7192e7cd6..eb48c940397a 100644=0A=
--- a/net/ipv4/igmp.c=0A=
+++ b/net/ipv4/igmp.c=0A=
@@ -1574,8 +1574,8 @@ static void inet_ifmcaddr_notify(struct net_device *d=
ev,=0A=
 /*=0A=
  *	A socket has joined a multicast group on device dev.=0A=
  */=0A=
-static void ____ip_mc_inc_group(struct in_device *in_dev, __be32 addr,=0A=
-				unsigned int mode, gfp_t gfp)=0A=
+static int ____ip_mc_inc_group(struct in_device *in_dev, __be32 addr,=0A=
+			       unsigned int mode, gfp_t gfp)=0A=
 {=0A=
 	struct ip_mc_list __rcu **mc_hash;=0A=
 	struct ip_mc_list *im;=0A=
@@ -1602,12 +1602,12 @@ static void ____ip_mc_inc_group(struct in_device *i=
n_dev, __be32 addr,=0A=
 	if  (im) {=0A=
 		WRITE_ONCE(im->users, im->users + 1);=0A=
 		ip_mc_add_src(in_dev, &addr, mode, 0, NULL, 0);=0A=
-		goto out;=0A=
+		return 0;=0A=
 	}=0A=
 =0A=
 	im =3D kzalloc_obj(*im, gfp);=0A=
 	if (!im)=0A=
-		goto out;=0A=
+		return -ENOBUFS;=0A=
 =0A=
 	WRITE_ONCE(im->users, 1);=0A=
 	im->interface =3D in_dev;=0A=
@@ -1637,8 +1637,7 @@ static void ____ip_mc_inc_group(struct in_device *in_=
dev, __be32 addr,=0A=
 	inet_ifmcaddr_notify(in_dev->dev, im, RTM_NEWMULTICAST);=0A=
 	if (!in_dev->dead)=0A=
 		ip_rt_multicast_event(in_dev);=0A=
-out:=0A=
-	return;=0A=
+	return 0;=0A=
 }=0A=
 =0A=
 void __ip_mc_inc_group(struct in_device *in_dev, __be32 addr, gfp_t gfp)=
=0A=
@@ -2062,7 +2061,9 @@ static int ip_mc_del1_src(struct ip_mc_list *pmc, int=
 sfmode,=0A=
 #ifdef CONFIG_IP_MULTICAST=0A=
 		if (psf->sf_oldin &&=0A=
 		    !IGMP_V1_SEEN(in_dev) && !IGMP_V2_SEEN(in_dev)) {=0A=
-			struct ip_sf_list *dpsf =3D kmalloc_obj(*dpsf, GFP_ATOMIC);=0A=
+			struct ip_sf_list *dpsf;=0A=
+=0A=
+			dpsf =3D kmalloc_obj(*dpsf, GFP_ATOMIC | __GFP_ACCOUNT);=0A=
 =0A=
 			if (dpsf) {=0A=
 				*dpsf =3D *psf;=0A=
@@ -2162,7 +2163,7 @@ static int ip_mc_add1_src(struct ip_mc_list *pmc, int=
 sfmode,=0A=
 		psf_prev =3D psf;=0A=
 	}=0A=
 	if (!psf) {=0A=
-		psf =3D kzalloc_obj(*psf, GFP_ATOMIC);=0A=
+		psf =3D kzalloc_obj(*psf, GFP_ATOMIC | __GFP_ACCOUNT);=0A=
 		if (!psf)=0A=
 			return -ENOBUFS;=0A=
 		psf->sf_inaddr =3D *psfsrc;=0A=
@@ -2244,7 +2245,8 @@ static int sf_setstate(struct ip_mc_list *pmc)=0A=
 					break;=0A=
 			}=0A=
 			if (!dpsf) {=0A=
-				dpsf =3D kmalloc_obj(*dpsf, GFP_ATOMIC);=0A=
+				dpsf =3D kmalloc_obj(*dpsf,=0A=
+						   GFP_ATOMIC | __GFP_ACCOUNT);=0A=
 				if (!dpsf)=0A=
 					continue;=0A=
 				*dpsf =3D *psf;=0A=
@@ -2392,13 +2394,17 @@ static int __ip_mc_join_group(struct sock *sk, stru=
ct ip_mreqn *imr,=0A=
 	if (!iml)=0A=
 		goto done;=0A=
 =0A=
+	err =3D ____ip_mc_inc_group(in_dev, addr, mode, GFP_KERNEL_ACCOUNT);=0A=
+	if (err) {=0A=
+		sock_kfree_s(sk, iml, sizeof(*iml));=0A=
+		goto done;=0A=
+	}=0A=
+=0A=
 	memcpy(&iml->multi, imr, sizeof(*imr));=0A=
 	iml->next_rcu =3D inet->mc_list;=0A=
 	iml->sflist =3D NULL;=0A=
 	iml->sfmode =3D mode;=0A=
 	rcu_assign_pointer(inet->mc_list, iml);=0A=
-	____ip_mc_inc_group(in_dev, addr, mode, GFP_KERNEL);=0A=
-	err =3D 0;=0A=
 done:=0A=
 	return err;=0A=
 }=0A=
@@ -2477,7 +2483,7 @@ int ip_mc_leave_group(struct sock *sk, struct ip_mreq=
n *imr)=0A=
 		*imlp =3D iml->next_rcu;=0A=
 =0A=
 		if (in_dev)=0A=
-			ip_mc_dec_group(in_dev, group);=0A=
+			__ip_mc_dec_group(in_dev, group, GFP_KERNEL_ACCOUNT);=0A=
 =0A=
 		/* decrease mem now to avoid the memleak warning */=0A=
 		atomic_sub(sizeof(*iml), &sk->sk_omem_alloc);=0A=
@@ -2923,7 +2929,9 @@ void ip_mc_drop_socket(struct sock *sk)=0A=
 		in_dev =3D inetdev_by_index(net, iml->multi.imr_ifindex);=0A=
 		(void) ip_mc_leave_src(sk, iml, in_dev);=0A=
 		if (in_dev)=0A=
-			ip_mc_dec_group(in_dev, iml->multi.imr_multiaddr.s_addr);=0A=
+			__ip_mc_dec_group(in_dev,=0A=
+					  iml->multi.imr_multiaddr.s_addr,=0A=
+					  GFP_KERNEL_ACCOUNT);=0A=
 		/* decrease mem now to avoid the memleak warning */=0A=
 		atomic_sub(sizeof(*iml), &sk->sk_omem_alloc);=0A=
 		kfree_rcu(iml, rcu);=0A=
diff --git a/net/ipv6/addrconf.c b/net/ipv6/addrconf.c=0A=
index 0c4f0a0ad451..ab06970229a9 100644=0A=
--- a/net/ipv6/addrconf.c=0A=
+++ b/net/ipv6/addrconf.c=0A=
@@ -2314,7 +2314,7 @@ void addrconf_leave_solict(struct inet6_dev *idev, co=
nst struct in6_addr *addr)=0A=
 		return;=0A=
 =0A=
 	addrconf_addr_solict_mult(addr, &maddr);=0A=
-	__ipv6_dev_mc_dec(idev, &maddr);=0A=
+	__ipv6_dev_mc_dec(idev, &maddr, GFP_KERNEL);=0A=
 }=0A=
 =0A=
 static void addrconf_join_anycast(struct inet6_ifaddr *ifp)=0A=
diff --git a/net/ipv6/mcast.c b/net/ipv6/mcast.c=0A=
index a9f2e474fad0..be648c768ecb 100644=0A=
--- a/net/ipv6/mcast.c=0A=
+++ b/net/ipv6/mcast.c=0A=
@@ -74,7 +74,7 @@ static struct workqueue_struct *mld_wq;=0A=
 static struct in6_addr mld2_all_mcr =3D MLD2_ALL_MCR_INIT;=0A=
 =0A=
 static void igmp6_join_group(struct ifmcaddr6 *ma);=0A=
-static void igmp6_leave_group(struct ifmcaddr6 *ma);=0A=
+static void igmp6_leave_group(struct ifmcaddr6 *ma, gfp_t gfp);=0A=
 static void mld_mca_work(struct work_struct *work);=0A=
 =0A=
 static void mld_ifc_event(struct inet6_dev *idev);=0A=
@@ -91,7 +91,8 @@ static int ip6_mc_add_src(struct inet6_dev *idev, const s=
truct in6_addr *pmca,=0A=
 static int ip6_mc_leave_src(struct sock *sk, struct ipv6_mc_socklist *iml,=
=0A=
 			    struct inet6_dev *idev);=0A=
 static int __ipv6_dev_mc_inc(struct net_device *dev,=0A=
-			     const struct in6_addr *addr, unsigned int mode);=0A=
+			     const struct in6_addr *addr, unsigned int mode,=0A=
+			     gfp_t gfp);=0A=
 =0A=
 #define MLD_QRV_DEFAULT		2=0A=
 /* RFC3810, 9.2. Query Interval */=0A=
@@ -232,7 +233,7 @@ static int __ipv6_sock_mc_join(struct sock *sk, int ifi=
ndex,=0A=
 	RCU_INIT_POINTER(mc_lst->sflist, NULL);=0A=
 =0A=
 	/* now add/increase the group membership on the device */=0A=
-	err =3D __ipv6_dev_mc_inc(dev, addr, mode);=0A=
+	err =3D __ipv6_dev_mc_inc(dev, addr, mode, GFP_KERNEL_ACCOUNT);=0A=
 =0A=
 	dev_put(dev);=0A=
 =0A=
@@ -275,7 +276,8 @@ static void __ipv6_sock_mc_drop(struct sock *sk, struct=
 ipv6_mc_socklist *mc_lst=0A=
 		ip6_mc_leave_src(sk, mc_lst, idev);=0A=
 =0A=
 		if (idev) {=0A=
-			__ipv6_dev_mc_dec(idev, &mc_lst->addr);=0A=
+			__ipv6_dev_mc_dec(idev, &mc_lst->addr,=0A=
+					  GFP_KERNEL_ACCOUNT);=0A=
 			in6_dev_put(idev);=0A=
 		}=0A=
 =0A=
@@ -739,7 +741,7 @@ static void igmp6_group_added(struct ifmcaddr6 *mc)=0A=
 	mld_ifc_event(mc->idev);=0A=
 }=0A=
 =0A=
-static void igmp6_group_dropped(struct ifmcaddr6 *mc)=0A=
+static void igmp6_group_dropped(struct ifmcaddr6 *mc, gfp_t gfp)=0A=
 {=0A=
 	struct net_device *dev =3D mc->idev->dev;=0A=
 	/* RTNL might not be held: dev->type and dev->addr_len can change.=0A=
@@ -763,14 +765,15 @@ static void igmp6_group_dropped(struct ifmcaddr6 *mc)=
=0A=
 		return;=0A=
 =0A=
 	if (!mc->idev->dead)=0A=
-		igmp6_leave_group(mc);=0A=
+		igmp6_leave_group(mc, gfp);=0A=
 =0A=
 	if (cancel_delayed_work(&mc->mca_work))=0A=
 		refcount_dec(&mc->mca_refcnt);=0A=
 }=0A=
 =0A=
 /* deleted ifmcaddr6 manipulation */=0A=
-static void mld_add_delrec(struct inet6_dev *idev, struct ifmcaddr6 *im)=
=0A=
+static void mld_add_delrec(struct inet6_dev *idev, struct ifmcaddr6 *im,=
=0A=
+			   gfp_t gfp)=0A=
 {=0A=
 	struct ifmcaddr6 *pmc;=0A=
 =0A=
@@ -782,7 +785,7 @@ static void mld_add_delrec(struct inet6_dev *idev, stru=
ct ifmcaddr6 *im)=0A=
 	 * for deleted items allows change reports to use common code with=0A=
 	 * non-deleted or query-response MCA's.=0A=
 	 */=0A=
-	pmc =3D kzalloc_obj(*pmc);=0A=
+	pmc =3D kzalloc_obj(*pmc, gfp);=0A=
 	if (!pmc)=0A=
 		return;=0A=
 =0A=
@@ -906,13 +909,13 @@ static void ma_put(struct ifmcaddr6 *mc)=0A=
 =0A=
 static struct ifmcaddr6 *mca_alloc(struct inet6_dev *idev,=0A=
 				   const struct in6_addr *addr,=0A=
-				   unsigned int mode)=0A=
+				   unsigned int mode, gfp_t gfp)=0A=
 {=0A=
 	struct ifmcaddr6 *mc;=0A=
 =0A=
 	mc_assert_locked(idev);=0A=
 =0A=
-	mc =3D kzalloc_obj(*mc);=0A=
+	mc =3D kzalloc_obj(*mc, gfp);=0A=
 	if (!mc)=0A=
 		return NULL;=0A=
 =0A=
@@ -975,7 +978,8 @@ static void inet6_ifmcaddr_notify(struct net_device *de=
v,=0A=
  *	device multicast group inc (add if not found)=0A=
  */=0A=
 static int __ipv6_dev_mc_inc(struct net_device *dev,=0A=
-			     const struct in6_addr *addr, unsigned int mode)=0A=
+			     const struct in6_addr *addr, unsigned int mode,=0A=
+			     gfp_t gfp)=0A=
 {=0A=
 	struct inet6_dev *idev;=0A=
 	struct ifmcaddr6 *mc;=0A=
@@ -1003,7 +1007,7 @@ static int __ipv6_dev_mc_inc(struct net_device *dev,=
=0A=
 		}=0A=
 	}=0A=
 =0A=
-	mc =3D mca_alloc(idev, addr, mode);=0A=
+	mc =3D mca_alloc(idev, addr, mode, gfp);=0A=
 	if (!mc) {=0A=
 		mutex_unlock(&idev->mc_lock);=0A=
 		in6_dev_put(idev);=0A=
@@ -1023,14 +1027,15 @@ static int __ipv6_dev_mc_inc(struct net_device *dev=
,=0A=
 =0A=
 int ipv6_dev_mc_inc(struct net_device *dev, const struct in6_addr *addr)=
=0A=
 {=0A=
-	return __ipv6_dev_mc_inc(dev, addr, MCAST_EXCLUDE);=0A=
+	return __ipv6_dev_mc_inc(dev, addr, MCAST_EXCLUDE, GFP_KERNEL);=0A=
 }=0A=
 EXPORT_SYMBOL(ipv6_dev_mc_inc);=0A=
 =0A=
 /*=0A=
  * device multicast group del=0A=
  */=0A=
-int __ipv6_dev_mc_dec(struct inet6_dev *idev, const struct in6_addr *addr)=
=0A=
+int __ipv6_dev_mc_dec(struct inet6_dev *idev, const struct in6_addr *addr,=
=0A=
+		      gfp_t gfp)=0A=
 {=0A=
 	struct ifmcaddr6 *ma, __rcu **map;=0A=
 =0A=
@@ -1047,7 +1052,7 @@ int __ipv6_dev_mc_dec(struct inet6_dev *idev, const s=
truct in6_addr *addr)=0A=
 				rcu_assign_pointer(*map,=0A=
 						   mc_dereference(ma->next, idev));=0A=
 =0A=
-				igmp6_group_dropped(ma);=0A=
+				igmp6_group_dropped(ma, gfp);=0A=
 				inet6_ifmcaddr_notify(idev->dev, ma,=0A=
 						      RTM_DELMULTICAST);=0A=
 				ip6_mc_clear_src(ma);=0A=
@@ -1074,7 +1079,7 @@ int ipv6_dev_mc_dec(struct net_device *dev, const str=
uct in6_addr *addr)=0A=
 	if (!idev)=0A=
 		return -ENODEV;=0A=
 =0A=
-	err =3D __ipv6_dev_mc_dec(idev, addr);=0A=
+	err =3D __ipv6_dev_mc_dec(idev, addr, GFP_KERNEL);=0A=
 	in6_dev_put(idev);=0A=
 =0A=
 	return err;=0A=
@@ -2396,7 +2401,9 @@ static int ip6_mc_del1_src(struct ifmcaddr6 *pmc, int=
 sfmode,=0A=
 =0A=
 		if (psf->sf_oldin && !(pmc->mca_flags & MAF_NOREPORT) &&=0A=
 		    !mld_in_v1_mode(idev)) {=0A=
-			struct ip6_sf_list *dpsf =3D kmalloc_obj(*dpsf);=0A=
+			struct ip6_sf_list *dpsf;=0A=
+=0A=
+			dpsf =3D kmalloc_obj(*dpsf, GFP_KERNEL_ACCOUNT);=0A=
 =0A=
 			if (dpsf) {=0A=
 				*dpsf =3D *psf;=0A=
@@ -2481,7 +2488,7 @@ static int ip6_mc_add1_src(struct ifmcaddr6 *pmc, int=
 sfmode,=0A=
 		psf_prev =3D psf;=0A=
 	}=0A=
 	if (!psf) {=0A=
-		psf =3D kzalloc_obj(*psf);=0A=
+		psf =3D kzalloc_obj(*psf, GFP_KERNEL_ACCOUNT);=0A=
 		if (!psf)=0A=
 			return -ENOBUFS;=0A=
 =0A=
@@ -2566,7 +2573,7 @@ static int sf_setstate(struct ifmcaddr6 *pmc)=0A=
 				    &psf->sf_addr))=0A=
 					break;=0A=
 			if (!dpsf) {=0A=
-				dpsf =3D kmalloc_obj(*dpsf);=0A=
+				dpsf =3D kmalloc_obj(*dpsf, GFP_KERNEL_ACCOUNT);=0A=
 				if (!dpsf)=0A=
 					continue;=0A=
 				*dpsf =3D *psf;=0A=
@@ -2725,7 +2732,7 @@ static int ip6_mc_leave_src(struct sock *sk, struct i=
pv6_mc_socklist *iml,=0A=
 	return err;=0A=
 }=0A=
 =0A=
-static void igmp6_leave_group(struct ifmcaddr6 *ma)=0A=
+static void igmp6_leave_group(struct ifmcaddr6 *ma, gfp_t gfp)=0A=
 {=0A=
 	mc_assert_locked(ma->idev);=0A=
 =0A=
@@ -2735,7 +2742,7 @@ static void igmp6_leave_group(struct ifmcaddr6 *ma)=
=0A=
 				ICMPV6_MGM_REDUCTION);=0A=
 		}=0A=
 	} else {=0A=
-		mld_add_delrec(ma->idev, ma);=0A=
+		mld_add_delrec(ma->idev, ma, gfp);=0A=
 		mld_ifc_event(ma->idev);=0A=
 	}=0A=
 }=0A=
@@ -2811,7 +2818,7 @@ void ipv6_mc_unmap(struct inet6_dev *idev)=0A=
 =0A=
 	mutex_lock(&idev->mc_lock);=0A=
 	for_each_mc_mclock(idev, i)=0A=
-		igmp6_group_dropped(i);=0A=
+		igmp6_group_dropped(i, GFP_KERNEL);=0A=
 	mutex_unlock(&idev->mc_lock);=0A=
 }=0A=
 =0A=
@@ -2828,7 +2835,7 @@ void ipv6_mc_down(struct inet6_dev *idev)=0A=
 	mutex_lock(&idev->mc_lock);=0A=
 	/* Withdraw multicast list */=0A=
 	for_each_mc_mclock(idev, i)=0A=
-		igmp6_group_dropped(i);=0A=
+		igmp6_group_dropped(i, GFP_KERNEL);=0A=
 	mutex_unlock(&idev->mc_lock);=0A=
 =0A=
 	/* Should stop work after group drop. or we will=0A=
@@ -2912,10 +2919,11 @@ void ipv6_mc_destroy_dev(struct inet6_dev *idev)=0A=
 	 * addrconf.c has NULL'd out dev->ip6_ptr so in6_dev_get() will=0A=
 	 * fail.=0A=
 	 */=0A=
-	__ipv6_dev_mc_dec(idev, &in6addr_linklocal_allnodes);=0A=
+	__ipv6_dev_mc_dec(idev, &in6addr_linklocal_allnodes, GFP_KERNEL);=0A=
 =0A=
 	if (idev->cnf.forwarding)=0A=
-		__ipv6_dev_mc_dec(idev, &in6addr_linklocal_allrouters);=0A=
+		__ipv6_dev_mc_dec(idev, &in6addr_linklocal_allrouters,=0A=
+				  GFP_KERNEL);=0A=
 =0A=
 	mutex_lock(&idev->mc_lock);=0A=
 	while ((i =3D mc_dereference(idev->mc_list, idev))) {=0A=
-- =0A=
2.43.0=0A=
=0A=
