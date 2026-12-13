Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.11.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797173135;
	b=Gn7Tkde+nZqGqidZjRpszMQPDlGD+HG0Cftq7aCENgiREJlss0D0bQLV29Sc5ZQRMSuq
	 Jd+DQ9+jclrlo5msgl1HgL+bKjTkoVUw56eeZuUMzIpIiZJAi9+9/VlkKi6AK4k8QhTM7
	 Bqi2FjD+hTD2eismrYw77Wn3J+NEWCLJ77k/FloS3Hz4Ttom3lHyByksX2cpaFJ5NNVYp
	 c1Hyrg9Ahy9l27BarN5eao2QQpfQ87qXRjWSLfu6DxthxQn60ic1DnVoXb1S4/s1qCmu+
	 Qwdd0fDVSxdAOqxQ0WcgUJuKe095OA3SQl9BCjA/T1F7nHB6CTww7OEGyNCVbNV+ycQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173135;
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
	bh=5+ZGA/m8Uu/M/kTTccCnIBV+X7cjpVGCHzix3/9xdgQ=;
	b=ch9DCIw9qtE1r2QeN7xuk3nd/L1RYa0vUvoOxalKDIggCBmgaMcgURCmfKYrFe33eNen
	 2Z8xTSFypSfgdyMaxAAQtOZPh10yvL93ayu3jpwB/vsiaP5Fwy4Je57Z/yEYhCwfBIcHh
	 kzXO57WMXEECrjdOg4zzg5MwMC5+dSSd4quDg1LZsZhx+yoGLjtMQ8ZGkern0g5VFJ5UP
	 Yp2rh9QoTEswdx0U4Ekyw+Xp0n05nyU7lFBbsNEuDwr91L039dTjLtznrzwy4/sEIpG/B
	 /6UXdS0BJXia4g+4cnGQId2PYFSI90JS6x+94GMnUIeAvWIkCOni2YfydBdZQSeEpEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=egsbLtYV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.11.23
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazolkn19012023.outbound.protection.outlook.com [52.103.11.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69EB4606A680;
	Sun, 13 Dec 2026 14:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69EB4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=egsbLtYV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hnU/guq3QWVywC5LkYc2ZKZAEjESoiwKjHKdNwjNY5qUEI5sfYUKBoY1il+ImnOaF2USmait7YGPhQ3NP/vG566iJuZbf6poQDmysiYpCZPssimyB4mAynMftdKEAuC6xAf9euAkCLEKlE7Sr2NOBCPJRPOYPnS/jgiAUu/WTDvIHEUOaeaE6QOmYG3EewlamzVfyKP7Gn0oWh2HFNXbbWG+gqFbclLt8YK+8fVycPs88uox9om6eMUK9dMviRUGSUrLj5dD585VJKpC3AOx16nXygfJ1d5xcCaOpHXcoZwNJXMcguvMq+BYyDQxxv8LXn9zGOfEp7wZxT7Jla76vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=5+ZGA/m8Uu/M/kTTccCnIBV+X7cjpVGCHzix3/9xdgQ=;
 b=MN15vFk2E+M7Zmi1b5dcE1+aLNJLo/yit444Kwh9/NcLDa3WTrvoncv4G49+PBgVdeom3JIhf9MD80fr0+qPMiYz80W+WLUZ0Kc2Z+ZrbIKWrCRUw97GaoOjbXhaOc8NYO7DIM6Yf2ic5zVHY+rpkvmKqdPKM/WOamVJE4KJPqB0zUCVePpuXnZYiNofIsZEklWWgkr6GDJAZ5Sn+KgoZGPz2lUQ3cDZO15dwDXykDjGxQvRj572YZYF73/YkDVUQRjY86QV4nLi8+wZ+iO0f5XJHPYmtZiYPC1un2AxE+kdCrt09uqq6mJBCmshguZTPz2HvLfSwDV5nnn6HRTLMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5+ZGA/m8Uu/M/kTTccCnIBV+X7cjpVGCHzix3/9xdgQ=;
 b=egsbLtYVgcBuVU5LfY9dAs2joEQnahm3FA8rkznxY+nHJ0aaTU/UXyp27jWV8jU8AAdMQReXTWclEbeQD/vjQdaFGutyKrgQGTFyy2lhyXs4yf35JI6vSyzh1395mYQf0YNREX5UjSg0705Nv/+FiFUi805G9BAWPdOIaFaLrhN9TemH4Y5R0G/QUhySOkphf1lHtOf3XbEgnFA90W6uTmuBMnWj2As0rqjsfg9eqPoWvJvFPeKotP0DGY4boCKd+psMFaI4U5fktQcLuBTjJtwOvTxA1z2h2LxBIB7kppKchfjyPxAegRfUsFsck1YUVru0j1jZRuqRqaEyvzG4PQ==
Received: from DM5PR05MB3292.namprd05.prod.outlook.com (2603:10b6:4:42::34) by
 PH7PR05MB9251.namprd05.prod.outlook.com (2603:10b6:510:1f0::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Sun, 13 Dec
 2026 14:45:31 +0000
Received: from DM5PR05MB3292.namprd05.prod.outlook.com
 ([fe80::6b3b:3284:92d5:791]) by DM5PR05MB3292.namprd05.prod.outlook.com
 ([fe80::6b3b:3284:92d5:791%5]) with mapi id 15.21.0688.011; Sun, 13 Dec 2026
 14:45:31 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: "netdev@vger.kernel.org" <netdev@vger.kernel.org>
CC: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, Simon Horman <horms@kernel.org>, Johannes Weiner
	<hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin
	<roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Muchun
 Song <muchun.song@linux.dev>, "cgroups@vger.kernel.org"
	<cgroups@vger.kernel.org>, "linux-mm@kvack.org" <linux-mm@kvack.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH net-next v3 3/3] net: multicast: account device records
 created by sockets to memcg
Thread-Topic: [PATCH net-next v3 3/3] net: multicast: account device records
 created by sockets to memcg
Thread-Index: AQHdixCabohfvUvvF0i6iObXc6erww==
Date: Sun, 13 Dec 2026 14:45:31 +0000
Message-ID: <20261213144523.2577371-4-x-professor@outlook.com>
References: <20261213144523.2577371-1-x-professor@outlook.com>
In-Reply-To: <20261213144523.2577371-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM5PR05MB3292:EE_|PH7PR05MB9251:EE_
x-ms-office365-filtering-correlation-id: 1d520065-47fd-4447-a00f-08df5927bc93
x-microsoft-antispam:
 BCL:0;ARA:14566002|16051099003|8062599012|31061999003|8060799015|19110799012|38102599003|25010399006|4140399003|51005399006|12121999013|24021099003|15080799012|10092599007|24121999003|22091999003|11091999009|21061999006|41001999006|12091999003|40105399003|26121999007|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?ADrjAbkQ/0cOb4s8s5zAc9TMQqFilQza/SasFkHXeHlnm3N2HwhWhca9AJ?=
 =?iso-8859-1?Q?DoJHPuCL4t6s3h3WdZ6czJuJxXaKWH7ugH0uju3r8h8fMxUN0kBVT8+9JB?=
 =?iso-8859-1?Q?WHtn21J8l1bcZp68fc2sbtMT6VB3YyL5lPjMuGIdO3qJtoBcsMe5px1ZLL?=
 =?iso-8859-1?Q?Hd91Euh5crRgGPl/1UdGY0KUxX5JlfjOPnnWJF32z/1IADc2e3l4JNdL98?=
 =?iso-8859-1?Q?KMVTiM74RZJ1uRuEbhFWSgV/2nKmmgQxb+IVwVQFxtj+smQFRloypnjh60?=
 =?iso-8859-1?Q?7r/h+RpB8wE6kijMNmuNon6VVkQKbQWSgitZ1OMdxNcNkjFpnFFCAiTQkB?=
 =?iso-8859-1?Q?w0dTB3iMp747FH+0mrBHKv5aT+Ou/bAyjGWx3LGmmrjJ33b5uPy0a/qiDa?=
 =?iso-8859-1?Q?YrUI+Wfw5uVo2zm1npYqRGoW8/iRu48sz3B9Fxpnc1laxu/pLMZCr8ZUj9?=
 =?iso-8859-1?Q?dNmGzwOh/ULHg5WTmUjEZ0aozIaAs1XjTZTt+1AdWi1r7QFN9zcsofPDze?=
 =?iso-8859-1?Q?sKBEqXIeHgZdB8hez+fs4tu+J786daXEknCeCNWBtYNjTx9HAOKYtx2VZx?=
 =?iso-8859-1?Q?RXcNZVhupQLO/aF24govR4UEteKWfA0XNNWx0HV8siIIqp67uorA9zNh2M?=
 =?iso-8859-1?Q?c2wKTNU4aBjx4pwXyrylpfB790zJv5x15bx4goMzPS2dWVwUwphzFCtUWV?=
 =?iso-8859-1?Q?TNgrzIaLCjqoXKA9n3hXkGbg/kNm5BcQmfYwbOkx20rYVsTi0mcTXOL5X4?=
 =?iso-8859-1?Q?yOVd5CmHRdYi7D3olTSjt1iAZ6Vj2cEZcrI/E4slpBkbbuAo2pMJGjBla7?=
 =?iso-8859-1?Q?Y8oNsROttkhXs5C4ROdNIEWekom5siGRrPd4v2UFt/w9zeGXO89s11++GC?=
 =?iso-8859-1?Q?09NY/U7zSg2kelwEXMwfblj1x/KSXMaKJ9DTLin4H/6zhC5bjDW1l4Wsvp?=
 =?iso-8859-1?Q?QtB0TWoeZ82DHm8WuIdI6PhZuG205cYZh4uiFRrU9CviCkwYmmdYk6IWem?=
 =?iso-8859-1?Q?DFsmIp8sVy6csIQRXQiQ2NW8ZDqvAJrBmb7KCn9gjWX1ctwlM8NElKgzxW?=
 =?iso-8859-1?Q?HUl2eeX9kyOawA6GktCgV+DiNkkHwUzmkV5lHcEXx6AHBLeggBZLKdvVn3?=
 =?iso-8859-1?Q?PRI4V54kxX1HEqOzjfxv+WEPtrJxREraf+UVt+lxpVQftdj6G93aE2N6CM?=
 =?iso-8859-1?Q?YBNymBRu04NDYMd11XrI6IC9CSH5AE7b47bmIvOc3SeAn5xT8dg1ntBlDf?=
 =?iso-8859-1?Q?jPwslSugWh9sJGA2BmmlaxoPuKrn5zCBaVZG8+b+7wBbhstUX+KqDxiDAD?=
 =?iso-8859-1?Q?ECk0En5ufzvuofG8STVaXXgpQQ=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?qHaDqGDC2/wVLO+rna9dm+OiBhWltnai6D/uZoKdkoVyoj5sBp2/W51fAC?=
 =?iso-8859-1?Q?1yb7oHTpXtF7r2dcWqOIoA9Vo9jwMzFN0hAdecHO8dnlHeZSveUuaGPdVf?=
 =?iso-8859-1?Q?FANPhJfxxtx2U11jn8j3a+X98uqSyKc5JLUMljevgMaJpmRoHdQGAtHI5D?=
 =?iso-8859-1?Q?MrUle9LLm0zLt+N4tghpAFpInrh04P8e35x1FzM38f149JKX/nY71Halm3?=
 =?iso-8859-1?Q?hwEPYkFhqG+opohszwzlmCNxDg1+G/R4aZjRUW7ES0cKxIwIzh/DA7bWTH?=
 =?iso-8859-1?Q?MONeWH9XnY/2otGDvDSgDj0Bsq4lIgT6wO1BMqpSnFm2Mp4rQ7ybyKsHs7?=
 =?iso-8859-1?Q?BYxzoe1fs26I7ULON3I7zfyk22BYykrrYGh9RWcNaOeubI+OMuRdYXoUZW?=
 =?iso-8859-1?Q?sIaGiAmh45N7+K5FLspC+fzD1m6Uk9zLwviOZmKNQiSJ/a8Lpn/IyjwbeD?=
 =?iso-8859-1?Q?rmwidcHtW3HRtbzd6FBBPg7gYB58ns31ndfOGYknXLicTtty9AU7dTUk1g?=
 =?iso-8859-1?Q?eaS2TORUyFVL90GSS9D8d/DeGf9eY13ew4Q8V9AG9QZtXB6k6YM7Nsnywi?=
 =?iso-8859-1?Q?1/RQ/I4k0U/D2Lt7ePyj313TaxLG3nLhNgfFVkMzmiqCmwBFtFYYLVHGDS?=
 =?iso-8859-1?Q?mpXsU4/g0SgJ9RWuJ3bEoMowi1waUZ8yLGyqhJh+ddEvoUntF0VZt3k2ao?=
 =?iso-8859-1?Q?QwRipAUw5mSQVIfAnZ6HvrRHHtnE1+h6m8veEh1w+6iD5Uz7FwUo5lZKWz?=
 =?iso-8859-1?Q?Rlas2MZ9fPJZMr8EsvTfFaq7qyycZRL4mELVqdz+Lw3HXiMboRbfYABG0l?=
 =?iso-8859-1?Q?25hINILI2XnJ+hf2aemdylONed8Qxo4V5tAndd4ECnI/KpV+qJeArgE2dI?=
 =?iso-8859-1?Q?OP0ZH5pi78qidyq/S1yjqQmNQ9bOZuIAGArBe3aNPloX4rLpZmbHIsq8bP?=
 =?iso-8859-1?Q?0Didv0JMDUu2DCgh/RNzdjhS9RgdroSwgK8pBqXnfhGlWVcezzmZ1Z+DBN?=
 =?iso-8859-1?Q?oeUtiu5mlq20KsjtHEMLv7oZDhU2RZeFZXxVz3TOYNnOqDm/fCyzvj+X2x?=
 =?iso-8859-1?Q?wyObvfuBQDawNR8Q7FqaXgzlopxS1C2QYH4lOkbIVEqNE98ZZ3OoH92VeQ?=
 =?iso-8859-1?Q?l+rsycvQ48jq8lag5PB50VNaqbbw/0TH65Pdzd6AljHRqsjXBPCWE7nflt?=
 =?iso-8859-1?Q?18JhU28sWDZECqBC0MEqWSjQpx1Pa/oKVTv13p/EiRWpzDDkFDdPvfFi93?=
 =?iso-8859-1?Q?JxY7ewo17/9leSedh8zKpwMm9+yCUglRASUsuBIAfpZlGeBR7NCVNytkcU?=
 =?iso-8859-1?Q?tuM6FKkm2zYy37cFR14WuHhjcg79ovPnxcrY3N4I0tzw3o7mbKZsOJHgRy?=
 =?iso-8859-1?Q?c2d1GHv/vFUNL5vf1MKjXysQ/M9DnrET4TahH6XFQDLUG8frzAOeSRwHBS?=
 =?iso-8859-1?Q?tFOjSCES/9/b2ZcO?=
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
X-MS-Exchange-CrossTenant-AuthSource: DM5PR05MB3292.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d520065-47fd-4447-a00f-08df5927bc93
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 14:45:31.1796
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR05MB9251

Socket joins, source filters and leaves also create device records:=0A=
IPv4 and IPv6 group records, their source entries, and records of=0A=
deleted groups and sources, which are kept until the state change=0A=
reports for them have been sent.  None of them are charged to the=0A=
memory cgroup.  Every group a socket joins can pin a group record, and=0A=
an unprivileged IPv6 socket can join thousands of groups.=0A=
=0A=
In a QEMU guest, an unprivileged user with default sysctls joined=0A=
58,500 IPv6 groups from 25 sockets on one interface; slab grew by about=0A=
39 MiB while the user's cgroup was charged less than 2 MiB.  About=0A=
18 MiB of that were group and membership records; most of the rest=0A=
were link-layer address entries, see below.  In a user and network=0A=
namespace, loops that join and leave distinct IPv4 or IPv6 groups kept=0A=
up to about 16 or 27 MiB of deleted group records at a time, also=0A=
uncharged.=0A=
=0A=
Charge these records to the task whose socket operation creates them:=0A=
=0A=
 - Group records and source entries are allocated with=0A=
   GFP_KERNEL_ACCOUNT.  IPv4 source entries are now allocated before=0A=
   the group's spinlock is taken: under it, they would need GFP_ATOMIC,=0A=
   whose __GFP_HIGH forces the charge past memory.max.=0A=
   ____ip_mc_inc_group() returns an error now, so that an IPv4 join=0A=
   fails with ENOBUFS when the group record cannot be allocated,=0A=
   instead of leaving a membership without a device record.=0A=
=0A=
 - Deleted group and source records only serve to send state change=0A=
   reports, and they are skipped when they cannot be allocated.  Socket=0A=
   operations allocate them with GFP_NOWAIT | __GFP_ACCOUNT.  A leave=0A=
   or close at the memory.max limit, which may run in do_exit(), then=0A=
   does not reclaim, throttle or invoke the OOM killer while it holds=0A=
   RTNL (IPv4) or the device's mc_lock (IPv6); the record is not=0A=
   created and its report is not sent instead.  That also happens while=0A=
   the cgroup is at memory.max with reclaimable page cache, mostly when=0A=
   a socket with many memberships is closed.=0A=
=0A=
 - mca_alloc(), mld_add_delrec(), ip_mc_add_src(), ip6_mc_add_src()=0A=
   and sf_setstate() take gfp flags from their callers, so that joins=0A=
   that are not charged, such as those for address configuration and=0A=
   link events, keep their current flags.=0A=
=0A=
The kernel users of the socket join functions, IPv4 and IPv6 address=0A=
auto-join, VXLAN, the IPVS sync daemon and TIPC UDP bearers, are=0A=
charged the same way, to the task that configures them.  Their IPv4=0A=
joins can now fail with ENOBUFS when the group record cannot be=0A=
allocated, where they used to succeed without a record.=0A=
=0A=
A record is charged to the task that creates it, even if other sockets=0A=
share it later, and a group created by address configuration stays=0A=
uncharged when a socket joins it.  Link-layer addresses added with=0A=
dev_mc_add(), and the copies of them that the rx mode work keeps, are=0A=
not charged.=0A=
=0A=
Signed-off-by: Yingjie Wang <x-professor@outlook.com>=0A=
---=0A=
With memory.max set to 16 MiB, the IPv6 joins above, IPv4 joins and=0A=
IPv4 source filters in a user and network namespace with raised=0A=
multicast limits, and the join/leave loops ran on the base kernel=0A=
without a memory.max event; with this change the memcg OOM killer=0A=
stopped all of them, with memory.peak at the limit.  With memory.max=0A=
at 4 MiB, a loop of IP_BLOCK_SOURCE and IP_UNBLOCK_SOURCE with new=0A=
sources was OOM-killed at the limit; with v2 it reached 9 MiB.  A task=0A=
that exited with 10,000 IPv6 memberships at memory.max did not invoke=0A=
the OOM killer.  Closing a socket with 8,000 IPv4 memberships while=0A=
memory.high was 20% below usage kept RTNL for at most 2 ms (v2: 4 s).=0A=
In a 64 MiB cgroup kept at memory.max by page cache, 19 of 50,000=0A=
IPv4 and 34 of 50,000 IPv6 leaves got no deleted record, and no=0A=
source addition failed; closing a socket with 8,000 memberships there=0A=
left 4,271 (IPv4) and 2,847 (IPv6) groups without one.=0A=
=0A=
 include/net/addrconf.h |  3 +-=0A=
 net/ipv4/igmp.c        | 84 ++++++++++++++++++++++++++++-------------=0A=
 net/ipv6/addrconf.c    |  2 +-=0A=
 net/ipv6/mcast.c       | 86 ++++++++++++++++++++++++------------------=0A=
 4 files changed, 110 insertions(+), 65 deletions(-)=0A=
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
index 27ba0cdcc342..20ac35e8b3fb 100644=0A=
--- a/net/ipv4/igmp.c=0A=
+++ b/net/ipv4/igmp.c=0A=
@@ -173,12 +173,12 @@ static void igmpv3_add_delrec(struct in_device *in_de=
v, struct ip_mc_list *im,=0A=
 			      gfp_t gfp);=0A=
 static void igmpv3_del_delrec(struct in_device *in_dev, struct ip_mc_list =
*im);=0A=
 static void igmpv3_clear_delrec(struct in_device *in_dev);=0A=
-static int sf_setstate(struct ip_mc_list *pmc);=0A=
+static int sf_setstate(struct ip_mc_list *pmc, gfp_t gfp);=0A=
 static void sf_markstate(struct ip_mc_list *pmc);=0A=
 #endif=0A=
 static void ip_mc_clear_src(struct ip_mc_list *pmc);=0A=
 static int ip_mc_add_src(struct in_device *in_dev, __be32 *pmca, int sfmod=
e,=0A=
-			 int sfcount, __be32 *psfsrc, int delta);=0A=
+			 int sfcount, __be32 *psfsrc, int delta, gfp_t gfp);=0A=
 =0A=
 static void ip_ma_put(struct ip_mc_list *im)=0A=
 {=0A=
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
@@ -1601,13 +1601,13 @@ static void ____ip_mc_inc_group(struct in_device *i=
n_dev, __be32 addr,=0A=
 =0A=
 	if  (im) {=0A=
 		WRITE_ONCE(im->users, im->users + 1);=0A=
-		ip_mc_add_src(in_dev, &addr, mode, 0, NULL, 0);=0A=
-		goto out;=0A=
+		ip_mc_add_src(in_dev, &addr, mode, 0, NULL, 0, gfp);=0A=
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
+			dpsf =3D kmalloc_obj(*dpsf, GFP_NOWAIT | __GFP_ACCOUNT);=0A=
 =0A=
 			if (dpsf) {=0A=
 				*dpsf =3D *psf;=0A=
@@ -2138,7 +2139,7 @@ static int ip_mc_del_src(struct in_device *in_dev, __=
be32 *pmca, int sfmode,=0A=
 		for_each_psf_mclock(pmc, psf)=0A=
 			psf->sf_crcount =3D 0;=0A=
 		igmp_ifc_event(pmc->interface);=0A=
-	} else if (sf_setstate(pmc) || changerec) {=0A=
+	} else if (sf_setstate(pmc, GFP_NOWAIT | __GFP_ACCOUNT) || changerec) {=
=0A=
 		igmp_ifc_event(pmc->interface);=0A=
 #endif=0A=
 	}=0A=
@@ -2151,7 +2152,7 @@ static int ip_mc_del_src(struct in_device *in_dev, __=
be32 *pmca, int sfmode,=0A=
  * Add multicast single-source filter to the interface list=0A=
  */=0A=
 static int ip_mc_add1_src(struct ip_mc_list *pmc, int sfmode,=0A=
-	__be32 *psfsrc)=0A=
+	__be32 *psfsrc, struct ip_sf_list **spare)=0A=
 {=0A=
 	struct ip_sf_list *psf, *psf_prev;=0A=
 =0A=
@@ -2162,9 +2163,11 @@ static int ip_mc_add1_src(struct ip_mc_list *pmc, in=
t sfmode,=0A=
 		psf_prev =3D psf;=0A=
 	}=0A=
 	if (!psf) {=0A=
-		psf =3D kzalloc_obj(*psf, GFP_ATOMIC);=0A=
+		psf =3D *spare;=0A=
 		if (!psf)=0A=
 			return -ENOBUFS;=0A=
+		*spare =3D pmc_dereference(psf->sf_next, pmc);=0A=
+		RCU_INIT_POINTER(psf->sf_next, NULL);=0A=
 		psf->sf_inaddr =3D *psfsrc;=0A=
 		if (psf_prev)=0A=
 			rcu_assign_pointer(psf_prev->sf_next, psf);=0A=
@@ -2195,7 +2198,7 @@ static void sf_markstate(struct ip_mc_list *pmc)=0A=
 	}=0A=
 }=0A=
 =0A=
-static int sf_setstate(struct ip_mc_list *pmc)=0A=
+static int sf_setstate(struct ip_mc_list *pmc, gfp_t gfp)=0A=
 {=0A=
 	struct ip_sf_list *psf, *dpsf;=0A=
 	int mca_xcount =3D pmc->sfcount[MCAST_EXCLUDE];=0A=
@@ -2244,7 +2247,7 @@ static int sf_setstate(struct ip_mc_list *pmc)=0A=
 					break;=0A=
 			}=0A=
 			if (!dpsf) {=0A=
-				dpsf =3D kmalloc_obj(*dpsf, GFP_ATOMIC);=0A=
+				dpsf =3D kmalloc_obj(*dpsf, gfp);=0A=
 				if (!dpsf)=0A=
 					continue;=0A=
 				*dpsf =3D *psf;=0A=
@@ -2265,14 +2268,25 @@ static int sf_setstate(struct ip_mc_list *pmc)=0A=
  * Add multicast source filter list to the interface list=0A=
  */=0A=
 static int ip_mc_add_src(struct in_device *in_dev, __be32 *pmca, int sfmod=
e,=0A=
-			 int sfcount, __be32 *psfsrc, int delta)=0A=
+			 int sfcount, __be32 *psfsrc, int delta, gfp_t gfp)=0A=
 {=0A=
+	struct ip_sf_list *new, *spare =3D NULL;=0A=
 	struct ip_mc_list *pmc;=0A=
 	int	isexclude;=0A=
 	int	i, err;=0A=
 =0A=
 	if (!in_dev)=0A=
 		return -ENODEV;=0A=
+	/* new source entries are linked in under pmc->lock */=0A=
+	for (i =3D 0; i < sfcount; i++) {=0A=
+		new =3D kzalloc_obj(*new, gfp);=0A=
+		if (!new) {=0A=
+			err =3D -ENOBUFS;=0A=
+			goto out_free;=0A=
+		}=0A=
+		RCU_INIT_POINTER(new->sf_next, spare);=0A=
+		spare =3D new;=0A=
+	}=0A=
 	rcu_read_lock();=0A=
 	for_each_pmc_rcu(in_dev, pmc) {=0A=
 		if (*pmca =3D=3D pmc->multiaddr)=0A=
@@ -2281,7 +2295,8 @@ static int ip_mc_add_src(struct in_device *in_dev, __=
be32 *pmca, int sfmode,=0A=
 	if (!pmc) {=0A=
 		/* MCA not found?? bug */=0A=
 		rcu_read_unlock();=0A=
-		return -ESRCH;=0A=
+		err =3D -ESRCH;=0A=
+		goto out_free;=0A=
 	}=0A=
 	spin_lock_bh(&pmc->lock);=0A=
 	rcu_read_unlock();=0A=
@@ -2294,7 +2309,7 @@ static int ip_mc_add_src(struct in_device *in_dev, __=
be32 *pmca, int sfmode,=0A=
 		WRITE_ONCE(pmc->sfcount[sfmode], pmc->sfcount[sfmode] + 1);=0A=
 	err =3D 0;=0A=
 	for (i =3D 0; i < sfcount; i++) {=0A=
-		err =3D ip_mc_add1_src(pmc, sfmode, &psfsrc[i]);=0A=
+		err =3D ip_mc_add1_src(pmc, sfmode, &psfsrc[i], &spare);=0A=
 		if (err)=0A=
 			break;=0A=
 	}=0A=
@@ -2325,11 +2340,18 @@ static int ip_mc_add_src(struct in_device *in_dev, =
__be32 *pmca, int sfmode,=0A=
 		for_each_psf_mclock(pmc, psf)=0A=
 			psf->sf_crcount =3D 0;=0A=
 		igmp_ifc_event(in_dev);=0A=
-	} else if (sf_setstate(pmc)) {=0A=
+	} else if (sf_setstate(pmc, gfp & __GFP_ACCOUNT ?=0A=
+			       GFP_NOWAIT | __GFP_ACCOUNT : GFP_ATOMIC)) {=0A=
 		igmp_ifc_event(in_dev);=0A=
 #endif=0A=
 	}=0A=
 	spin_unlock_bh(&pmc->lock);=0A=
+out_free:=0A=
+	while (spare) {=0A=
+		new =3D rcu_dereference_protected(spare->sf_next, true);=0A=
+		kfree(spare);=0A=
+		spare =3D new;=0A=
+	}=0A=
 	return err;=0A=
 }=0A=
 =0A=
@@ -2392,13 +2414,17 @@ static int __ip_mc_join_group(struct sock *sk, stru=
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
@@ -2477,7 +2503,8 @@ int ip_mc_leave_group(struct sock *sk, struct ip_mreq=
n *imr)=0A=
 		*imlp =3D iml->next_rcu;=0A=
 =0A=
 		if (in_dev)=0A=
-			ip_mc_dec_group(in_dev, group);=0A=
+			__ip_mc_dec_group(in_dev, group,=0A=
+					  GFP_NOWAIT | __GFP_ACCOUNT);=0A=
 =0A=
 		/* decrease mem now to avoid the memleak warning */=0A=
 		atomic_sub(sizeof(*iml), &sk->sk_omem_alloc);=0A=
@@ -2625,7 +2652,8 @@ int ip_mc_source(int add, int omode, struct sock *sk,=
 struct=0A=
 	 * together with its first source=0A=
 	 */=0A=
 	err =3D ip_mc_add_src(in_dev, &mreqs->imr_multiaddr, omode, 1,=0A=
-			    &mreqs->imr_sourceaddr, pmc->sfmode =3D=3D omode);=0A=
+			    &mreqs->imr_sourceaddr, pmc->sfmode =3D=3D omode,=0A=
+			    GFP_KERNEL_ACCOUNT);=0A=
 	/* -ESRCH: no device entry for the group, update the socket only */=0A=
 	if (err && err !=3D -ESRCH) {=0A=
 		sock_kfree_s(sk, newpsl,=0A=
@@ -2710,7 +2738,8 @@ int ip_mc_msfilter(struct sock *sk, struct ip_msfilte=
r *msf, int ifindex)=0A=
 		memcpy(newpsl->sl_addr, msf->imsf_slist_flex,=0A=
 		       flex_array_size(msf, imsf_slist_flex, msf->imsf_numsrc));=0A=
 		err =3D ip_mc_add_src(in_dev, &msf->imsf_multiaddr,=0A=
-			msf->imsf_fmode, newpsl->sl_count, newpsl->sl_addr, 0);=0A=
+			msf->imsf_fmode, newpsl->sl_count, newpsl->sl_addr, 0,=0A=
+			GFP_KERNEL_ACCOUNT);=0A=
 		if (err) {=0A=
 			sock_kfree_s(sk, newpsl,=0A=
 				     struct_size(newpsl, sl_addr,=0A=
@@ -2720,7 +2749,8 @@ int ip_mc_msfilter(struct sock *sk, struct ip_msfilte=
r *msf, int ifindex)=0A=
 	} else {=0A=
 		newpsl =3D NULL;=0A=
 		(void) ip_mc_add_src(in_dev, &msf->imsf_multiaddr,=0A=
-				     msf->imsf_fmode, 0, NULL, 0);=0A=
+				     msf->imsf_fmode, 0, NULL, 0,=0A=
+				     GFP_KERNEL_ACCOUNT);=0A=
 	}=0A=
 	psl =3D rtnl_dereference(pmc->sflist);=0A=
 	if (psl) {=0A=
@@ -2933,7 +2963,9 @@ void ip_mc_drop_socket(struct sock *sk)=0A=
 		in_dev =3D inetdev_by_index(net, iml->multi.imr_ifindex);=0A=
 		(void) ip_mc_leave_src(sk, iml, in_dev);=0A=
 		if (in_dev)=0A=
-			ip_mc_dec_group(in_dev, iml->multi.imr_multiaddr.s_addr);=0A=
+			__ip_mc_dec_group(in_dev,=0A=
+					  iml->multi.imr_multiaddr.s_addr,=0A=
+					  GFP_NOWAIT | __GFP_ACCOUNT);=0A=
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
index a9f2e474fad0..0dcc4501df17 100644=0A=
--- a/net/ipv6/mcast.c=0A=
+++ b/net/ipv6/mcast.c=0A=
@@ -74,12 +74,12 @@ static struct workqueue_struct *mld_wq;=0A=
 static struct in6_addr mld2_all_mcr =3D MLD2_ALL_MCR_INIT;=0A=
 =0A=
 static void igmp6_join_group(struct ifmcaddr6 *ma);=0A=
-static void igmp6_leave_group(struct ifmcaddr6 *ma);=0A=
+static void igmp6_leave_group(struct ifmcaddr6 *ma, gfp_t gfp);=0A=
 static void mld_mca_work(struct work_struct *work);=0A=
 =0A=
 static void mld_ifc_event(struct inet6_dev *idev);=0A=
 static bool mld_in_v1_mode(const struct inet6_dev *idev);=0A=
-static int sf_setstate(struct ifmcaddr6 *pmc);=0A=
+static int sf_setstate(struct ifmcaddr6 *pmc, gfp_t gfp);=0A=
 static void sf_markstate(struct ifmcaddr6 *pmc);=0A=
 static void ip6_mc_clear_src(struct ifmcaddr6 *pmc);=0A=
 static int ip6_mc_del_src(struct inet6_dev *idev, const struct in6_addr *p=
mca,=0A=
@@ -87,11 +87,12 @@ static int ip6_mc_del_src(struct inet6_dev *idev, const=
 struct in6_addr *pmca,=0A=
 			  int delta);=0A=
 static int ip6_mc_add_src(struct inet6_dev *idev, const struct in6_addr *p=
mca,=0A=
 			  int sfmode, int sfcount, const struct in6_addr *psfsrc,=0A=
-			  int delta);=0A=
+			  int delta, gfp_t gfp);=0A=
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
+					  GFP_NOWAIT | __GFP_ACCOUNT);=0A=
 			in6_dev_put(idev);=0A=
 		}=0A=
 =0A=
@@ -483,7 +485,7 @@ int ip6_mc_source(int add, int omode, struct sock *sk,=
=0A=
 	 * together with its first source=0A=
 	 */=0A=
 	err =3D ip6_mc_add_src(idev, group, omode, 1, source,=0A=
-			     pmc->sfmode =3D=3D omode);=0A=
+			     pmc->sfmode =3D=3D omode, GFP_KERNEL_ACCOUNT);=0A=
 	/* -ESRCH: no device entry for the group, update the socket only */=0A=
 	if (err && err !=3D -ESRCH) {=0A=
 		sock_kfree_s(sk, newpsl,=0A=
@@ -574,7 +576,8 @@ int ip6_mc_msfilter(struct sock *sk, struct group_filte=
r *gsf,=0A=
 		}=0A=
 =0A=
 		err =3D ip6_mc_add_src(idev, group, gsf->gf_fmode,=0A=
-				     newpsl->sl_count, newpsl->sl_addr, 0);=0A=
+				     newpsl->sl_count, newpsl->sl_addr, 0,=0A=
+				     GFP_KERNEL_ACCOUNT);=0A=
 		if (err) {=0A=
 			sock_kfree_s(sk, newpsl, struct_size(newpsl, sl_addr,=0A=
 							     newpsl->sl_max));=0A=
@@ -582,7 +585,8 @@ int ip6_mc_msfilter(struct sock *sk, struct group_filte=
r *gsf,=0A=
 		}=0A=
 	} else {=0A=
 		newpsl =3D NULL;=0A=
-		ip6_mc_add_src(idev, group, gsf->gf_fmode, 0, NULL, 0);=0A=
+		ip6_mc_add_src(idev, group, gsf->gf_fmode, 0, NULL, 0,=0A=
+			       GFP_KERNEL_ACCOUNT);=0A=
 	}=0A=
 =0A=
 	psl =3D sock_dereference(pmc->sflist, sk);=0A=
@@ -739,7 +743,7 @@ static void igmp6_group_added(struct ifmcaddr6 *mc)=0A=
 	mld_ifc_event(mc->idev);=0A=
 }=0A=
 =0A=
-static void igmp6_group_dropped(struct ifmcaddr6 *mc)=0A=
+static void igmp6_group_dropped(struct ifmcaddr6 *mc, gfp_t gfp)=0A=
 {=0A=
 	struct net_device *dev =3D mc->idev->dev;=0A=
 	/* RTNL might not be held: dev->type and dev->addr_len can change.=0A=
@@ -763,14 +767,15 @@ static void igmp6_group_dropped(struct ifmcaddr6 *mc)=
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
@@ -782,7 +787,7 @@ static void mld_add_delrec(struct inet6_dev *idev, stru=
ct ifmcaddr6 *im)=0A=
 	 * for deleted items allows change reports to use common code with=0A=
 	 * non-deleted or query-response MCA's.=0A=
 	 */=0A=
-	pmc =3D kzalloc_obj(*pmc);=0A=
+	pmc =3D kzalloc_obj(*pmc, gfp);=0A=
 	if (!pmc)=0A=
 		return;=0A=
 =0A=
@@ -906,13 +911,13 @@ static void ma_put(struct ifmcaddr6 *mc)=0A=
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
@@ -975,7 +980,8 @@ static void inet6_ifmcaddr_notify(struct net_device *de=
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
@@ -996,14 +1002,15 @@ static int __ipv6_dev_mc_inc(struct net_device *dev,=
=0A=
 	for_each_mc_mclock(idev, mc) {=0A=
 		if (ipv6_addr_equal(&mc->mca_addr, addr)) {=0A=
 			WRITE_ONCE(mc->mca_users, mc->mca_users + 1);=0A=
-			ip6_mc_add_src(idev, &mc->mca_addr, mode, 0, NULL, 0);=0A=
+			ip6_mc_add_src(idev, &mc->mca_addr, mode, 0, NULL, 0,=0A=
+				       gfp);=0A=
 			mutex_unlock(&idev->mc_lock);=0A=
 			in6_dev_put(idev);=0A=
 			return 0;=0A=
 		}=0A=
 	}=0A=
 =0A=
-	mc =3D mca_alloc(idev, addr, mode);=0A=
+	mc =3D mca_alloc(idev, addr, mode, gfp);=0A=
 	if (!mc) {=0A=
 		mutex_unlock(&idev->mc_lock);=0A=
 		in6_dev_put(idev);=0A=
@@ -1023,14 +1030,15 @@ static int __ipv6_dev_mc_inc(struct net_device *dev=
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
@@ -1047,7 +1055,7 @@ int __ipv6_dev_mc_dec(struct inet6_dev *idev, const s=
truct in6_addr *addr)=0A=
 				rcu_assign_pointer(*map,=0A=
 						   mc_dereference(ma->next, idev));=0A=
 =0A=
-				igmp6_group_dropped(ma);=0A=
+				igmp6_group_dropped(ma, gfp);=0A=
 				inet6_ifmcaddr_notify(idev->dev, ma,=0A=
 						      RTM_DELMULTICAST);=0A=
 				ip6_mc_clear_src(ma);=0A=
@@ -1074,7 +1082,7 @@ int ipv6_dev_mc_dec(struct net_device *dev, const str=
uct in6_addr *addr)=0A=
 	if (!idev)=0A=
 		return -ENODEV;=0A=
 =0A=
-	err =3D __ipv6_dev_mc_dec(idev, addr);=0A=
+	err =3D __ipv6_dev_mc_dec(idev, addr, GFP_KERNEL);=0A=
 	in6_dev_put(idev);=0A=
 =0A=
 	return err;=0A=
@@ -2396,7 +2404,9 @@ static int ip6_mc_del1_src(struct ifmcaddr6 *pmc, int=
 sfmode,=0A=
 =0A=
 		if (psf->sf_oldin && !(pmc->mca_flags & MAF_NOREPORT) &&=0A=
 		    !mld_in_v1_mode(idev)) {=0A=
-			struct ip6_sf_list *dpsf =3D kmalloc_obj(*dpsf);=0A=
+			struct ip6_sf_list *dpsf;=0A=
+=0A=
+			dpsf =3D kmalloc_obj(*dpsf, GFP_NOWAIT | __GFP_ACCOUNT);=0A=
 =0A=
 			if (dpsf) {=0A=
 				*dpsf =3D *psf;=0A=
@@ -2459,7 +2469,7 @@ static int ip6_mc_del_src(struct inet6_dev *idev, con=
st struct in6_addr *pmca,=0A=
 		for_each_psf_mclock(pmc, psf)=0A=
 			psf->sf_crcount =3D 0;=0A=
 		mld_ifc_event(pmc->idev);=0A=
-	} else if (sf_setstate(pmc) || changerec) {=0A=
+	} else if (sf_setstate(pmc, GFP_NOWAIT | __GFP_ACCOUNT) || changerec) {=
=0A=
 		mld_ifc_event(pmc->idev);=0A=
 	}=0A=
 =0A=
@@ -2468,7 +2478,7 @@ static int ip6_mc_del_src(struct inet6_dev *idev, con=
st struct in6_addr *pmca,=0A=
 =0A=
 /* Add multicast single-source filter to the interface list */=0A=
 static int ip6_mc_add1_src(struct ifmcaddr6 *pmc, int sfmode,=0A=
-			   const struct in6_addr *psfsrc)=0A=
+			   const struct in6_addr *psfsrc, gfp_t gfp)=0A=
 {=0A=
 	struct ip6_sf_list *psf, *psf_prev;=0A=
 =0A=
@@ -2481,7 +2491,7 @@ static int ip6_mc_add1_src(struct ifmcaddr6 *pmc, int=
 sfmode,=0A=
 		psf_prev =3D psf;=0A=
 	}=0A=
 	if (!psf) {=0A=
-		psf =3D kzalloc_obj(*psf);=0A=
+		psf =3D kzalloc_obj(*psf, gfp);=0A=
 		if (!psf)=0A=
 			return -ENOBUFS;=0A=
 =0A=
@@ -2514,7 +2524,7 @@ static void sf_markstate(struct ifmcaddr6 *pmc)=0A=
 	}=0A=
 }=0A=
 =0A=
-static int sf_setstate(struct ifmcaddr6 *pmc)=0A=
+static int sf_setstate(struct ifmcaddr6 *pmc, gfp_t gfp)=0A=
 {=0A=
 	int mca_xcount =3D pmc->mca_sfcount[MCAST_EXCLUDE];=0A=
 	struct ip6_sf_list *psf, *dpsf;=0A=
@@ -2566,7 +2576,7 @@ static int sf_setstate(struct ifmcaddr6 *pmc)=0A=
 				    &psf->sf_addr))=0A=
 					break;=0A=
 			if (!dpsf) {=0A=
-				dpsf =3D kmalloc_obj(*dpsf);=0A=
+				dpsf =3D kmalloc_obj(*dpsf, gfp);=0A=
 				if (!dpsf)=0A=
 					continue;=0A=
 				*dpsf =3D *psf;=0A=
@@ -2584,7 +2594,7 @@ static int sf_setstate(struct ifmcaddr6 *pmc)=0A=
 /* Add multicast source filter list to the interface list */=0A=
 static int ip6_mc_add_src(struct inet6_dev *idev, const struct in6_addr *p=
mca,=0A=
 			  int sfmode, int sfcount, const struct in6_addr *psfsrc,=0A=
-			  int delta)=0A=
+			  int delta, gfp_t gfp)=0A=
 {=0A=
 	struct ifmcaddr6 *pmc;=0A=
 	int	isexclude;=0A=
@@ -2609,7 +2619,7 @@ static int ip6_mc_add_src(struct inet6_dev *idev, con=
st struct in6_addr *pmca,=0A=
 			   pmc->mca_sfcount[sfmode] + 1);=0A=
 	err =3D 0;=0A=
 	for (i =3D 0; i < sfcount; i++) {=0A=
-		err =3D ip6_mc_add1_src(pmc, sfmode, &psfsrc[i]);=0A=
+		err =3D ip6_mc_add1_src(pmc, sfmode, &psfsrc[i], gfp);=0A=
 		if (err)=0A=
 			break;=0A=
 	}=0A=
@@ -2636,7 +2646,8 @@ static int ip6_mc_add_src(struct inet6_dev *idev, con=
st struct in6_addr *pmca,=0A=
 		for_each_psf_mclock(pmc, psf)=0A=
 			psf->sf_crcount =3D 0;=0A=
 		mld_ifc_event(idev);=0A=
-	} else if (sf_setstate(pmc)) {=0A=
+	} else if (sf_setstate(pmc, gfp & __GFP_ACCOUNT ?=0A=
+			       GFP_NOWAIT | __GFP_ACCOUNT : GFP_KERNEL)) {=0A=
 		mld_ifc_event(idev);=0A=
 	}=0A=
 	return err;=0A=
@@ -2725,7 +2736,7 @@ static int ip6_mc_leave_src(struct sock *sk, struct i=
pv6_mc_socklist *iml,=0A=
 	return err;=0A=
 }=0A=
 =0A=
-static void igmp6_leave_group(struct ifmcaddr6 *ma)=0A=
+static void igmp6_leave_group(struct ifmcaddr6 *ma, gfp_t gfp)=0A=
 {=0A=
 	mc_assert_locked(ma->idev);=0A=
 =0A=
@@ -2735,7 +2746,7 @@ static void igmp6_leave_group(struct ifmcaddr6 *ma)=
=0A=
 				ICMPV6_MGM_REDUCTION);=0A=
 		}=0A=
 	} else {=0A=
-		mld_add_delrec(ma->idev, ma);=0A=
+		mld_add_delrec(ma->idev, ma, gfp);=0A=
 		mld_ifc_event(ma->idev);=0A=
 	}=0A=
 }=0A=
@@ -2811,7 +2822,7 @@ void ipv6_mc_unmap(struct inet6_dev *idev)=0A=
 =0A=
 	mutex_lock(&idev->mc_lock);=0A=
 	for_each_mc_mclock(idev, i)=0A=
-		igmp6_group_dropped(i);=0A=
+		igmp6_group_dropped(i, GFP_KERNEL);=0A=
 	mutex_unlock(&idev->mc_lock);=0A=
 }=0A=
 =0A=
@@ -2828,7 +2839,7 @@ void ipv6_mc_down(struct inet6_dev *idev)=0A=
 	mutex_lock(&idev->mc_lock);=0A=
 	/* Withdraw multicast list */=0A=
 	for_each_mc_mclock(idev, i)=0A=
-		igmp6_group_dropped(i);=0A=
+		igmp6_group_dropped(i, GFP_KERNEL);=0A=
 	mutex_unlock(&idev->mc_lock);=0A=
 =0A=
 	/* Should stop work after group drop. or we will=0A=
@@ -2912,10 +2923,11 @@ void ipv6_mc_destroy_dev(struct inet6_dev *idev)=0A=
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
