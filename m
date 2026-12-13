Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797173129;
	b=S1aMfZuJfNwwsiSlTgLUZoh07O28yfRM15ZcLhsVeMZj5YSkBu9MFzQLHpFKxQZc6O4S
	 qEQXEYQ1vXEarl70HKW587+KF0QfXrs21sBGiEs+Qs8vUDc7JJluhs12MdykxcxjjP6LM
	 WWVg2lix3sc2D+oe7nWquHnJffJjq30sTIs4r3jlt8pGehHZPUxd1KUCgIWgm4vCm2z/l
	 qpRM83iiQV4oojt57DcHVbST4KG+nVWCQt+E/oqNgXc2U6DPa8JfzjTNSwzzNWSMnc03B
	 lYR0xUrFCwHitdGQQtrg80eDpYqDmCPL/DdEyP69CNhAr7RO1RnNphP9CtZ4ycUUo2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173129;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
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
	bh=+E1TdvOIceMRNTlBh/tGYpexn69+8hvx3O2nXnqkqM8=;
	b=UWhJVMCcqm0UdxIrrhJkkEyHa4FVzs6R4bqcs77nfCS4jBVDRfEjy2x29jfqYgM5mz9/
	 thyhErr6EerKhJiY1S7KIctYe1W/tMbtiV9mBJKpD5XCeY4aD1hAnWOJdO2baxWEV1sXC
	 74ZGLoyH5O7bIerc52MWA7aoXrUyp0EsrGsWZmVy2IfcsQS/7JHcuH0eTpK/geBDAsnzc
	 +DDOqMgXMxg4GU7mPFFhmboWxp74k0Co3/2Hqhjb44PPlQbu5HDNg6RvjTguMW4Oa5QUo
	 0D+x51wX9ESwwyqKw7lhzWOWay33P5TVbOOkHoJKjYPiuRH0xRpH25hIA/PZpvERIyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=JH7ilJMU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.21
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azolkn19010021.outbound.protection.outlook.com [52.103.12.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CE1606A31D;
	Sun, 13 Dec 2026 14:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4CE1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=JH7ilJMU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pGpbVVycR0Wla1PjBbxdhYiPU3zmNvDHsjtWMMbEMMj9Q9grDJYHR4AjdxOP8xtA5Nb7J949C0HTkYaPRuTPRefZsLEDIcbTo4bUNOLS8FPuvR9PUG5RU3m1FVZs9A6ze4LiPkHm3Difme5GUS3vex7wJveZ4gtrEs8xvdotGTXBqbLQ3kTIzfHgF1kDdQh6KXgyV6PogtblKHIvTrD/dXHNKzvGG/VbVbonXR//+IePVPJQArkVEA8Uv7mx0iIX0cWrvuS16V36K0lmQMb0VeM6j1C8X9xbOPGvXTxXaHsNqfLoIfiAtIfYVkjRxETmdKDqvM9X8fTDRlox2fsiWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=+E1TdvOIceMRNTlBh/tGYpexn69+8hvx3O2nXnqkqM8=;
 b=do3Bee2SlyoxVx6VScHJMuRfo5NgonKjsDP8f+8kkewV14Bg4XXJz4FbSezhWqf22jYHASLcFdg+NHLwHH3jnE2NY6BXxbVlF9c2b5JH9Ogu85+BVPKgSYOzrOhesqI51MAyl8kyI+FSAWShuWCFHf5boNFZWp+6W8vX8Sj3oEFJi5eFiEuI/cByxGhd9n0+1EVy1cY+hu+HbdfktRv/Tq1mX2+65NCoPU7QZXumqD2+FP6GIDP/IdB3uS3+95NQK19cUyG0nN1AoEDEBK2OqdcOKupcNdlehC5Q3R1xoIEZJqKa3YCTgpHv9KtWDVwF/9xCMqIMS7HbeGonDIHp4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+E1TdvOIceMRNTlBh/tGYpexn69+8hvx3O2nXnqkqM8=;
 b=JH7ilJMUWikT6KsokfNNCUvke16cY42ySP68biDwFd3y49AGkLS5QQ/XUOXUlLK9btdZrx32u0PXss8EPWCC/B7svIZX4A/iy+Jw8ceurLZLtwqDZunVPgTs7h5XVTdB2yQKzOCENmCKyLohGB9P8cFfqPBst4xL9naFJVEfSCFHW98AtGqLDaxuGURs+8FtRINtT2sYRBtsaPI/OHD7RVarrG2DZvwaNaAkr030SkK/DH5yIo24TbnQ++X6yWg2BMKCFxqI/gZ+1WbdsihnYrlxSe8e8lx7x+Ok4BhGelyNKG6/EPF8R/BHgNrXXytsZXWo6DmwxP0vaqmVwyIGHg==
Received: from DM5PR05MB3292.namprd05.prod.outlook.com (2603:10b6:4:42::34) by
 PH7PR05MB9251.namprd05.prod.outlook.com (2603:10b6:510:1f0::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Sun, 13 Dec
 2026 14:45:25 +0000
Received: from DM5PR05MB3292.namprd05.prod.outlook.com
 ([fe80::6b3b:3284:92d5:791]) by DM5PR05MB3292.namprd05.prod.outlook.com
 ([fe80::6b3b:3284:92d5:791%5]) with mapi id 15.21.0688.011; Sun, 13 Dec 2026
 14:45:25 +0000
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
Subject: [PATCH net-next v3 0/3] net: multicast: account memberships and
 device records to memcg
Thread-Topic: [PATCH net-next v3 0/3] net: multicast: account memberships and
 device records to memcg
Thread-Index: AQHdixCWObJPmsj8aUSqfTNeS8BmNA==
Date: Sun, 13 Dec 2026 14:45:25 +0000
Message-ID: <20261213144523.2577371-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM5PR05MB3292:EE_|PH7PR05MB9251:EE_
x-ms-office365-filtering-correlation-id: 6ced260a-3c63-429e-e405-08df5927b914
x-microsoft-antispam:
 BCL:0;ARA:14566002|8062599012|31061999003|8060799015|19110799012|38102599003|25010399006|4140399003|51005399006|12121999013|24021099003|15080799012|10092599007|5062599005|24121999003|22091999003|11091999009|21061999006|41001999006|1602099012|40105399003|10035399007|30101999006|26121999007|102099032|440099028|4302099013|3412199025;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?OwBDAEPiJggkbV6xrfl6CR0T8enS4tAgqdYW8clFBebSgx+B3Nu0jHB4kw?=
 =?iso-8859-1?Q?T9iWA/arRFWeP79kSzLBxfsTIuTeO8sD8L3Mot5lp3PId9mqekXO4ohM/M?=
 =?iso-8859-1?Q?eLZ67jOsFaIV++1u4Yav/qtFQXoZVFgT2WhH3bOBq2elaEfb4xHchZvogZ?=
 =?iso-8859-1?Q?QuzIredSA/VZBP5FqAVylJq3015EFrePxmv+lFyQjebasrZGpOvYIvkcoK?=
 =?iso-8859-1?Q?g/nseVMuuXQrM2aNkELO+6YmHobu7Cqy9DzI4OrxfGaKCPFbn+itOMNhaA?=
 =?iso-8859-1?Q?tD4sGXOwR6NqrdVAowTa9Yg08oWTb3XL4TD4vJ+4v+BHCfmDec23rwkERF?=
 =?iso-8859-1?Q?FjyW+V3A0Isao05Bvmkd+s2dWTd5n6eXCr4a4DTF6k+aKfH8ndy7BTl1hq?=
 =?iso-8859-1?Q?Cs3oDl6mijvnIWcFDQvCQKGb/dHGd1gz3l3jo/q8ta7G3+pgY+p513LvyK?=
 =?iso-8859-1?Q?IEyt09QS1ECjx9rS18nB9RfekwWtiz4GVieBWaeQtuRLUmqJaJjhS858cJ?=
 =?iso-8859-1?Q?JDgtrKq3sJpT+8Scf1u6oC0qI8QCbWW2JPPKgruuC8XIcMP1KgiVDzEbIG?=
 =?iso-8859-1?Q?FlFZYxMxIj6jlh2RLcabk7vpz9kL+eYHLjTrOnp8pahwHW5OM+vM+S0ymU?=
 =?iso-8859-1?Q?aAek4PTnu9pt5gda906Ckx+W9gMFaPeficdltrRch4STv3IwmMeyzc9wDp?=
 =?iso-8859-1?Q?ni1qDMHa+LQ3oFq6/Rmzxoi7KjUyCSP05KWKmG450wht1BAN+4IopNqAo8?=
 =?iso-8859-1?Q?y3ui3pF3WifYJgzwOXmiGEBl+ljY3HkgowJ8a4uMY8P3dPoR4LnkYcwgVW?=
 =?iso-8859-1?Q?4UGVKxALSZ0oROfciw9KvuzWJhsgvKa+AppgWCH/z5q5fUEOaYZxJLuJsS?=
 =?iso-8859-1?Q?QGvL4+gpBZbdqNDiiffHFZtmFGzXJDz0+9lx5Nd73/x1rvQsU1/XA/xZc1?=
 =?iso-8859-1?Q?oLzOuhtw+coJEpIiF+s9GFN/nX87Mq2/OoYJ12LaHtNM7WHAA9aG6kFywp?=
 =?iso-8859-1?Q?SViIUQsWcMCd0iIn5si1dqLR83euM/+iFHSwreeMDcvimNMYDeqZU7QX3P?=
 =?iso-8859-1?Q?kD70ouM/m0hZAV2j5fbRSJX1JDr7iyIhPHt11Fpi+1tJmXvuqY6lmUrSzR?=
 =?iso-8859-1?Q?pV5EVKpJN3Yt5Q5luPFeyaN7OdnvGPTwxRC2QxFcueBKzfNApNSrNXwB6v?=
 =?iso-8859-1?Q?PKpPumvtIPZUPYEFtqqyS8kiaoSFjJ6UOgB7euw+QXBdK5uJvk5EvaesUO?=
 =?iso-8859-1?Q?i1OPNsl97rxsNvG98c/Ix6jJHWzM0f0OazaMD7vqQn1/hrsQO8AMGtjk3y?=
 =?iso-8859-1?Q?w7oYGdLlnYkBYwVhfrFijTBF6ek6zqge9xr9h5tRj0EBkCY4bg4kOoU3xK?=
 =?iso-8859-1?Q?2HVvznfkzU?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?UvMpzzp5dTIQR2L5N21lNr0CxPCJ2n5MIV7CiojCG9gsa015xAJ1V3URoX?=
 =?iso-8859-1?Q?6Sa5MPv29iOBtSjVy7nOOimcReeyMmzVddUrRt3G2t03st7MJPvXNgT8e4?=
 =?iso-8859-1?Q?offQrwBcesRpnGBnwj20QZatHKrM530SXp2shnPx75SPh5ZvkQGZjLVfPi?=
 =?iso-8859-1?Q?S3fO0lWM2MNPfltfALaqdKce8EV9rIhxMIJ2ETlRBmU8m9+EQ7K4JjexFh?=
 =?iso-8859-1?Q?9ndrkkO75cza7Uv1AuZSeGXWdk8k6rH8zQ27XZMa56vLkYvXTAZ45+MARR?=
 =?iso-8859-1?Q?Hcxc4IC7qWpGZ57j8sEIyCLKV0K3ov400pAkcA/kh2PE0yCVXNVrSCp2+Z?=
 =?iso-8859-1?Q?v3soP3A2nyit7fiMxEhTaR1EicetVfzAsSMpZUpAaKJGUESg0pYI7vwgLn?=
 =?iso-8859-1?Q?vX2KaNUjUdEZ/Zs7dXp70RjXdR7z0hcPVAWt/iJg5aWXQk7sD+U/8FWXjl?=
 =?iso-8859-1?Q?FSNT3H00aGc0ceQa5oRoOG1lIqICy88OD8bal2MzxT/F9doEsfCtVVGbek?=
 =?iso-8859-1?Q?beVD8Maqi4cTBi5HCnQSxlRUt/a41tABRk5PmCec3tB6A724SGuhazr1mK?=
 =?iso-8859-1?Q?S37mSpkHw4S0tGrxNEVmygN8bSBE3XTQMdAt6XArSyvK6D1S27q13bhhTO?=
 =?iso-8859-1?Q?PnDsiS1TNXEGK6AjHPSt4qyAxmplr0V3N+UeopDdw+S/9ZUcIwDZhMDo1N?=
 =?iso-8859-1?Q?cYVN98T3eKQvFODgTaamX+sxpznHkGvjn5cdhjA1foQ3Euk+Ax/E85B3fd?=
 =?iso-8859-1?Q?g1aF1qj6IVXMa828Pqso/JvsqcgkTzmLcjjdAns1M01LukMfkgQqN63pDp?=
 =?iso-8859-1?Q?2OVoSFXqOtWD3VS4ivPOaTJiTrkeKZzDhI18oKS+fg4uaYRiYTdh3Tn+B9?=
 =?iso-8859-1?Q?COWR7OQWH/ObZ3b6OhQgRYYQvFf0uU90EHEpQFYmonHs8aAge5vjZ8KrFP?=
 =?iso-8859-1?Q?Y1Gm+VuVj2fNmKtR1grCPL43vZwbvMcfPkq+wJALcFh0sr/RR3PngVdXkS?=
 =?iso-8859-1?Q?UBv7831ZgDxdzzVqQ5zZaaRBrIm3bNlHAjmSXBAB+YBp8oU+L8JmdpwQL+?=
 =?iso-8859-1?Q?f8vTGk8otm4bmTuIvfL8n1SDpPnf0hBwcyk0S/mwLFJW1akmjaZ4gx5KMh?=
 =?iso-8859-1?Q?Z7RR5bRlVn7z2hHoeWwvgKB+rc+LvrvWkA8fxSfuDTQIgfwXZd8ZyuFq/4?=
 =?iso-8859-1?Q?LNoPnE8Eozgx1k4D8BKgh3gL7qLNv1LLYizTwNUNESW8LnVr51MbZFzaR7?=
 =?iso-8859-1?Q?vIWi90OCDokBDuGTnWURIcCHpaYsEC9B70WxdIkoieCipKO9N2sqSXwOfo?=
 =?iso-8859-1?Q?VELUr4ZV2wNcNnjPyleH+WhWftUoAqcVs6+sh0efRx/jhydRgJbywk6/7F?=
 =?iso-8859-1?Q?goTWVqM0UBZLo0rrYLphXtJ3hMfum/wPBMqgLPDFLUECLaNNidxwg=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ced260a-3c63-429e-e405-08df5927b914
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 14:45:25.3231
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR05MB9251

Multicast memberships, their source filters and the device records=0A=
they create are not charged to memory cgroups, so a task can keep a=0A=
lot of kernel memory outside its memory.max limit.  In a QEMU guest,=0A=
an unprivileged user with default sysctls joined 58,500 IPv6 groups=0A=
from 25 sockets on one interface; slab grew by about 39 MiB while the=0A=
user's cgroup was charged less than 2 MiB.=0A=
=0A=
Patch 1 makes adding a source to a socket filter fail without changing=0A=
state.  The allocation of the source list can already fail today, when=0A=
the socket's optmem_max budget is used up, and then leaves the filter=0A=
in INCLUDE mode with no sources.  Patches 2 and 3 charge the socket=0A=
and the device allocations.  What a join still leaves uncharged is the=0A=
link-layer address entry and the two copies of it that the rx mode=0A=
work keeps; on the dummy device used here, that is about as much again=0A=
as what is now charged.=0A=
=0A=
Changes in v3:=0A=
- Rebased on net-next with commit 0376f17f2bfe ("igmp: use=0A=
  copy-on-write RCU updates in ip_mc_source()"), as Ido asked.  Patch 1=0A=
  now changes ip_mc_source() the same way as ip6_mc_source(), and=0A=
  patch 2 also charges the list that ip_mc_source() now allocates when=0A=
  a source is removed.=0A=
- Patch 1: the commit message gave an IPv6 request with gsr_interface 0=0A=
  as an example of -ESRCH.  That case is a separate, older problem=0A=
  (Sashiko, see below), so it now names the MTU case instead.=0A=
- Patch 3 (Sashiko): deleted group and source records made by socket=0A=
  operations use GFP_NOWAIT | __GFP_ACCOUNT instead of=0A=
  GFP_KERNEL_ACCOUNT or GFP_ATOMIC | __GFP_ACCOUNT, so a task that=0A=
  exits at memory.max no longer invokes the OOM killer, and dropping a=0A=
  socket's groups is no longer throttled by memory.high under RTNL.=0A=
  IPv4 source entries are allocated with GFP_KERNEL_ACCOUNT before=0A=
  pmc->lock is taken, so they are no longer force-charged.  In my reply=0A=
  to the v2 review I said they would use GFP_NOWAIT as well, but with=0A=
  that, 6,593 of 20,000 IP_BLOCK_SOURCE calls failed with ENOBUFS in a=0A=
  cgroup that page cache kept at memory.max.  ip_mc_add_src(),=0A=
  ip6_mc_add_src() and sf_setstate() take gfp flags, so that joins=0A=
  made by the kernel do not charge deleted source records to the=0A=
  current task.  The commit message now lists the kernel users of the=0A=
  socket join functions and says that a record which cannot be charged=0A=
  means a lost report.=0A=
v2: https://lore.kernel.org/r/20261205081856.2229881-1-x-professor@outlook.=
com=0A=
v1: https://lore.kernel.org/r/cover.1795102467.git.x-professor@outlook.com=
=0A=
=0A=
Sashiko also pointed out that, with gsr_interface 0, ip6_mc_source()=0A=
takes the device from a route lookup but can match the socket's=0A=
membership on a different device.  An unprivileged socket can then=0A=
move another socket's reference on the routed device, and the other=0A=
socket stops receiving the group.  That is older than this series and=0A=
not changed by it.=0A=
=0A=
Tested in x86_64 QEMU guests on net-next 5d3c93171e62, with and without=0A=
this series:=0A=
 - W=3D1 builds of the kernel, of the affected objects after each patch,=0A=
   and with allmodconfig, i386 and CONFIG_IP_MULTICAST=3Dn, and a build=0A=
   with lockdep, KASAN and kmemleak for the runtime tests below;=0A=
 - the optmem_max case from patch 1, as uid 1000: 4/4 -> 0/4 group=0A=
   datagrams on the base, 4/4 -> 4/4 with the series;=0A=
 - slab fault injection on the source list and source entry=0A=
   allocations: the base reports success with the source missing from=0A=
   the device filter, the series returns ENOBUFS and keeps the filter=0A=
   and the membership;=0A=
 - MCAST_BLOCK_SOURCE with gsr_interface 0 while the route for the=0A=
   group uses a different device, blocking a source after an MTU change=0A=
   that recreated the device's IP state, normal IPv4 and IPv6 source=0A=
   join/leave sequences, and leaving a source that was never added=0A=
   behave the same on both kernels; so do the IGMPv3 and MLDv2 records=0A=
   sent when an any-source membership becomes INCLUDE {S};=0A=
 - the memory cgroup tests described in patch 3.=0A=
No warnings, BUG reports or splats in the guest consoles.  Kernel=0A=
selftests were not run.=0A=
=0A=
Yingjie Wang (3):=0A=
  net: multicast: keep source filter state when adding a source fails=0A=
  net: multicast: account socket memberships and source lists to memcg=0A=
  net: multicast: account device records created by sockets to memcg=0A=
=0A=
 include/net/addrconf.h   |   3 +-=0A=
 net/ipv4/igmp.c          | 123 +++++++++++++++++++++++++--------------=0A=
 net/ipv4/ip_sockglue.c   |  33 ++++++-----=0A=
 net/ipv6/addrconf.c      |   2 +-=0A=
 net/ipv6/ipv6_sockglue.c |  11 +++-=0A=
 net/ipv6/mcast.c         | 123 ++++++++++++++++++++++-----------------=0A=
 6 files changed, 183 insertions(+), 112 deletions(-)=0A=
=0A=
=0A=
base-commit: 5d3c93171e62a9892679b0c19d591533521a24bc=0A=
-- =0A=
2.43.0=0A=
=0A=
