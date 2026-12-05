Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458752;
	b=wG5Iuk0DFT3/oeKKvF3ZgcDU1SxRw66hU7KviW/AJft5GfN7Uq3E8PCTT64r8lpgPBeh
	 acs9FCrKEZ6KvOwUELVwfXPIFV1YR/eeCfcj3F5VKdTSXa44PDl0Cc8/w5k4f+9CoblKn
	 syqEpaN1fvWBGMLCeGW9L4mVgkpzkhynN+e5oM1rfcXMa7ngXYm7NtkbT1Kt9pKtGddML
	 joHS608jn/8JVy7UmlDVkZd2Npvoxx0M1TXNeWrVxp/+0GQADW3u2vk7IGiHD/C+pS2FA
	 DWG6bojg8aTDrl9uye1mHrFyWmi3RTBvonp7Hm5Xo4U9cexrtSrQEoWsfl/KKSr6IbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458752;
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
	bh=CQQzonQ1fNTFTT2w3KVES5BPDHnpxDRo410uEwmLYmo=;
	b=kH9Yfjcs9pjR3/K9zFYTX5BSFPsiop+p4dZjKloOQooJl/SKs3RW3b3ADLmWsHgKZU1I
	 /Toio0TMBdRsv0qBgn2GHXFxfFv0flcRKQmZKVmif2a8mz0llMkFcMa739cWVHWAoC2Sv
	 ZCF6J5aedmvc+nWPLfFPZJVoGyQad0jABgPovZtFaAttXRtlUrObopqBQ3c7NtYtcxKeh
	 bG/YcQR087nxWMl3FU4zujpJuH1N5afC5+blHJKNra6hE+zXiNaMkHdG1eKnJyWqBsrkx
	 0OTjJnNTlnDqZUizAA4lQxbDdh5jS/xBXzB9yfjSUx8QTBXhq2ioO8DMjY6e2/n1crA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="LnVdT/+o";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.0
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazolkn19010000.outbound.protection.outlook.com [52.103.2.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8313606A681;
	Sat,  5 Dec 2026 08:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8313606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=LnVdT/+o
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CBoKMtO9X5jnPtOVGxlUeNGaaAilq+7KoJJxHDa9AcqsmJsk+F3bqPuTcEw2aYZY85+3qPf8Q7MniAjHsh38whUD4d6/DLs2SjcTvDudQ05ICffpYYD0SZ2oNpWlijitCASu1o/JFQdoo6EDmojdqOLT627U6vdXMRAjK3jXMa8w/Ux7MTjlHTFd7AfwG29h3BJrTny+T1emNLlhpPhehHQRMCZX9pxJYIhaSmE1cR8iSKY8mClO5WnUWCC8mCB+6RbvtpiTr3vJmlhRnT9am/+3dnOMeYQJM27b0MHla7mPjUCl2YPVH1nlGcxALkKzKi4v/DyULE09uxWhYoE0Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=CQQzonQ1fNTFTT2w3KVES5BPDHnpxDRo410uEwmLYmo=;
 b=Qeom7ulMmgh8Ukdf9bOE/JyMdOw2UVCxm99rqRt+K/IpYVGFyNH+MJxN9+J3NjpxwNdzfzCkPVtX6ss6oZytkGl8Lom7X5nB6NFz1A9VWc8/gh/10LOmpkXQ7pJsFsEipwIQzqpOu4ciDgHK+dE5k6+LYOjVQNEYb4panw2vTNspNKeCpFlm1Yz0n+qwVnG4w8S6U1jrXXdHNrUxggC0j6yTu8GJmL43Tk9fhpWrPl6z9G8NipJw/Fbll1DAzvuIraOXP0emREqLnTpNwZ9DSjZ/51mTw8MVdM7+/wCt0AhjZtcwuMGoTCCS4pzcptyE3Ujzp3/4b1OJGtZSvYb0yQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CQQzonQ1fNTFTT2w3KVES5BPDHnpxDRo410uEwmLYmo=;
 b=LnVdT/+oN6KXo4W8qdU/JCS+L+3yCg8PmRsHd75L21/U2Upz8jv/XucqK+DSqSQeUus5jf74dkr6kIRV0p9JhTQXErUipRuutevdzUKypjdL1/4llXN1Q0ghAYP0NrvMWlBQWcPnmPAiDVLnh5yc05MgwrghvmaqL3SpQQEgKlslsch0GqSApluNRgcWitypEGea8P6unIzmlRwlJ2q7s27cF9i2Aa4dPf0/k2dkwfjr69FxySzbXXypvZF2vE8c1Z7cPYrJOUR/0ZAqjssUI/HpDLZn4XKL0zu7kxltm43PYTabvW1fnwxX3srh8iZzqW51QvDl7Vo4yo7Qw3zq/g==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by PH0PR05MB999497.namprd05.prod.outlook.com (2603:10b6:510:11b::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:19:09 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.010; Sat, 5 Dec 2026
 08:19:09 +0000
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
Subject: [PATCH net-next v2 1/3] net: multicast: keep source filter state when
 adding a source fails
Thread-Topic: [PATCH net-next v2 1/3] net: multicast: keep source filter state
 when adding a source fails
Thread-Index: AQHdhJFN8Mpm20oO+Uufmej6nGtZ/g==
Date: Sat, 5 Dec 2026 08:19:09 +0000
Message-ID: <20261205081907.2229988-1-x-professor@outlook.com>
References: <20261205081856.2229881-1-x-professor@outlook.com>
In-Reply-To: <20261205081856.2229881-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|PH0PR05MB999497:EE_
x-ms-office365-filtering-correlation-id: b484c241-2fd1-4604-53e4-08df52a86fc2
x-microsoft-antispam:
 BCL:0;ARA:14566002|41001999006|51005399006|24121999003|22091999003|15080799012|24021099003|10092599007|31061999003|19110799012|8060799015|8062599012|4140399003|38102599003|25010399006|102099032|3412199025|440099028|30101999006|40105399003|26121999007;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?r/TtN1rE9v2Ci+Y5UdNI5FlGrTlVZTsRhEP4lEtsJY8JCrmjBe9vG+7kYt?=
 =?iso-8859-1?Q?P1oH3mbM6LGze5HwWvqV8FsXwzA+j5djc+wFmV4bUM6+WITcHo0Ubf0rFN?=
 =?iso-8859-1?Q?UyBQj+49owjMcyxhDVfSgJgDC8C8lcyko7mLyP90sze9XCMVkXtHW1HM+K?=
 =?iso-8859-1?Q?D7xdcqHHJwjCR+rYP+qVNcoXSEWmBwowDIEigQRBx9pI5KBKZVm75K6uzL?=
 =?iso-8859-1?Q?ouNpBfKUAeAyhuxFuSVW0C9RR15d6Fi9dLAa9Tdkrlmt/dhqawSnj5Tba4?=
 =?iso-8859-1?Q?sRwNzjoHqk21pY9jVo2z/AmVo8Cdxwtm6cWAsl0qwAQUooEm0pao3D2QOA?=
 =?iso-8859-1?Q?cChUQgHAWD4qm4ZcwWZF559Woevb5oA+5Nb4CvPqPZcylIfxLYd6Pl0VVV?=
 =?iso-8859-1?Q?/HncoCK1zK/rmiDURXRDiBZgFymWksoRaor9maB9T3gtQBdgOKtBwLWz6y?=
 =?iso-8859-1?Q?nHp23k7kBA0oEOz+wXOpSbUfiatFCPmCmJkObUPNIoNcV6KUxDOJ76o+uF?=
 =?iso-8859-1?Q?Ngc0RrZqnEVOvqm0cxHE0zcCF0y/5PiRC8VaXhox9QcEqe0v8BuSQQvmJ0?=
 =?iso-8859-1?Q?TR7XP8W8zEbD6Yt+cvhMXPlp6sT8BQsnI0lN2eRoNNIbt+ZsFMcvMn1hQs?=
 =?iso-8859-1?Q?UJE583DGUV871kTKBbuzRPL+iVRAcJ+MztMbyDLA1Vel0nk3DOB87LB4Ge?=
 =?iso-8859-1?Q?B8eqrUo4aXyxHKxENxNEbBZM5eppYV/q+XckooGRVFZAiGGX9y+4PeTcUY?=
 =?iso-8859-1?Q?tqchxtAwsA4CCG7B9T5Mgck2aqct0kd6dEZCYGzTaZ8HCluq2TMfwrryqy?=
 =?iso-8859-1?Q?HI+sCyx4FmkFSKzojuaqirNXCn81qhjN8bH76CCc/VH8n14wyC+oG3zzkV?=
 =?iso-8859-1?Q?HayPc3CRLRT7suR9jPcLnPSQKJvm903ncT0Yg355c2i2TjV2N0wQTisNu+?=
 =?iso-8859-1?Q?1aFv4qRVy7eH7+m7VkkJMnOjaZYTL0lhbFdZ24+DY711aXKhPFUw32hirZ?=
 =?iso-8859-1?Q?RMLpxqI1UZmpkeuT+4XcrAxH0q2UHZlqNEgApJ+JmlZCeBq7b0dTf/Xe4+?=
 =?iso-8859-1?Q?vM7aGpREPYS24KcXOY97jdnzzQ572cvDzDfzoVwJzw03AZD4Y5Utc0RQvR?=
 =?iso-8859-1?Q?9pO505CGJm0jisq6mx6zw4/nZdpp0qIsRzYcS8dUAAlP2JeXSs7aVAPoUF?=
 =?iso-8859-1?Q?wOxhowu2Z0Sg5g=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?EXlxEmr2H3NlRij8dzwUuEHQ0F1K6+0sVoM3KBb/Lzs02e18HSIOt4aeko?=
 =?iso-8859-1?Q?yUCyg6mgi7BDgNlGootCjbk3NLQIcrl6lFiwlFTUQdJLmWQXOUHUmijGNa?=
 =?iso-8859-1?Q?d7JofUZ+VHOC8n6I/PSlUbrdf8BtbyhGzhVkCb7umFECc50hpeZE8tO2S/?=
 =?iso-8859-1?Q?hw+GiZ4WtnWyxpRbp/SwLTvGE8U4uB0CabZzDMAFVt7bxhecteB3lc5aYl?=
 =?iso-8859-1?Q?f+YIiyEvK7z6Xx/RVlrivUUNUkY7Lff70SdTbnKUUqJ5yOruLHTPu0FVOh?=
 =?iso-8859-1?Q?8/ZygftLOCuKEF4kTo9GTucfGS1PxwGd/L//t311WlTuNv4Qau3NB9psnc?=
 =?iso-8859-1?Q?CsurLyGduHjmwrownM5LxPIemz17igMqLN/JRaXzaaujSZ5rYIZv6RD6of?=
 =?iso-8859-1?Q?jawDSoKlui/bc7P5xdcgt7byNZ297MafswgS2f5LQmIMzvsWdCAB1X2n4b?=
 =?iso-8859-1?Q?49wYdH3agH91JUIfHENDXlliiSMe9of7Ylj/OMZBt4Aip8FwNldJqhdEuU?=
 =?iso-8859-1?Q?R4bwMtthFjDNnRbKzxFsNFO0AaZFyzNRjhWzgFvslSYvS/joEolHYsSxQ0?=
 =?iso-8859-1?Q?EKLryD/tBtqNN2sADy8C1ueTzwoSO4QnuFh0YZusTXalB+UXJKx8uOjMh8?=
 =?iso-8859-1?Q?Vi03zAOcb9lmTRluK2FHicqgCnTUxUWcnRcTuCdN+UB5pl4cNvcOtxT5ua?=
 =?iso-8859-1?Q?WsbtrQRxkaqffPPnOIeV/CH2x4Pqg0nFM8vC+KZllRX0fdTHMLwP0LQKT7?=
 =?iso-8859-1?Q?UK/lnQIh4oRHQgokCD1EzuqtS/UbiEjU1IRy4+kZN1S1D0OrUzAo5sAwRd?=
 =?iso-8859-1?Q?T2EEbCCYL98GplZtMZ6FSB6PVSLU3PP/TBOi9GUEiTNfFRYLhmqsZlifVO?=
 =?iso-8859-1?Q?BMgYqisq7NIPanif385jvXdXK+vyBWCzmZy9YqFK/CsMxAWU/hxvM7S87F?=
 =?iso-8859-1?Q?3tssQsKIehNIByzuckBvniASS8ow5zCj7oPfa+5XqhAM/WANZ/gwkx473q?=
 =?iso-8859-1?Q?qNZxkRoC3jg78XjAbTGmoQUgBEABfJE5r3w1m7tiWczHDelWPuGMJRgY6G?=
 =?iso-8859-1?Q?w60lUcp5GMmF54gmnD2Ep3Pnx8euDozzokdAxJEyYt+HxLZcZIjtU4QIEu?=
 =?iso-8859-1?Q?Tx3F9vkOrAYjhy87tkEOwyCXjhEsPyiVBJoOcotp7PRkw4Nggvx1sakKQL?=
 =?iso-8859-1?Q?Z2hezUhqe+UHiEMqBuW+2pKnYcGiqpzRbwafu8jzcRveQLA7cuc4skhoZN?=
 =?iso-8859-1?Q?SMXbpMdY6xFR+HlNg38A2KAR1cCLEVDV1DWuv6bqaZspa7Ryrnvyl5QdCd?=
 =?iso-8859-1?Q?JKpJVfl79gXcXkAF/443zgWfur3jeR21K2X4ssp0SM/BFOTorRbm+mjFsb?=
 =?iso-8859-1?Q?cNpBWf7+ejCN3pca2LW3E4zwjN6zU9aAFtIvXaqTfKkYi0M+lxJkd1v0K/?=
 =?iso-8859-1?Q?d3B1wtZMXaFOPuSG?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: b484c241-2fd1-4604-53e4-08df52a86fc2
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 08:19:09.2432
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR05MB999497

When a source is added to a membership that has no source filter yet,=0A=
ip_mc_source() and ip6_mc_source() first move the socket's reference on=0A=
the device group to the requested filter mode, then allocate the socket=0A=
source list, and only then add the source to the device.  The mode=0A=
switch is not undone when the allocation fails, and errors from adding=0A=
the source to the device are ignored.=0A=
=0A=
The source list comes from sock_kmalloc(), which fails once the=0A=
socket's optmem_max budget is used up.  An unprivileged IPv6 socket can=0A=
use it up with about 2,300 memberships.  MCAST_JOIN_SOURCE_GROUP on an=0A=
any-source membership of that socket then returns ENOBUFS but leaves=0A=
the filter in INCLUDE mode with no sources, so the socket stops=0A=
receiving the group: in a QEMU guest it received 4 of 4 datagrams=0A=
before the call and 0 of 4 after it.  If adding the source to the=0A=
device fails, the call succeeds, but the device filter does not have=0A=
the source.  MCAST_JOIN_SOURCE_GROUP and IP_ADD_SOURCE_MEMBERSHIP also=0A=
keep a membership they created when the source cannot be added.  The=0A=
next patches charge these allocations to the memory cgroup, which makes=0A=
such failures more likely.=0A=
=0A=
Allocate the source list before changing any state.  Add the source to=0A=
the device and, for a membership without a filter, take the reference on=0A=
the new mode in the same ip_mc_add_src() or ip6_mc_add_src() call; both=0A=
undo their own changes on failure.  Drop the reference on the old mode=0A=
only after that succeeds.  Return an error from the device update except=0A=
-ESRCH, which means that the device has no entry for the group.  That=0A=
happens for example when an IPv6 request with gsr_interface 0 resolves=0A=
to a different device than the membership's, and such calls have always=0A=
succeeded.  Drop a membership created by the same setsockopt() call if=0A=
the source cannot be added.=0A=
=0A=
Removing a source that was never added is already handled by=0A=
commit 2f14be6c9b9e ("ipv4/ipv6: preserve multicast filters after a=0A=
failed source leave").=0A=
=0A=
The device side of this was found with slab fault injection while=0A=
testing the next patches.=0A=
=0A=
Signed-off-by: Yingjie Wang <x-professor@outlook.com>=0A=
---=0A=
With this change, the MCAST_JOIN_SOURCE_GROUP case above still fails=0A=
with ENOBUFS, but the filter stays in EXCLUDE mode and the group is=0A=
still received (4/4 before and after).  Injected allocation failures for=0A=
IPv4 and IPv6 return ENOBUFS and leave the filter and the membership=0A=
unchanged.  MCAST_BLOCK_SOURCE with gsr_interface 0 still succeeds when=0A=
the route for the group uses a different device than the membership's.=0A=
The IGMPv3 and MLDv2 records sent when an any-source membership becomes=0A=
INCLUDE {S} are the same as before.=0A=
=0A=
 net/ipv4/igmp.c          | 80 +++++++++++++++++++++++-----------------=0A=
 net/ipv4/ip_sockglue.c   | 33 ++++++++++-------=0A=
 net/ipv6/ipv6_sockglue.c | 11 +++++-=0A=
 net/ipv6/mcast.c         | 30 +++++++++------=0A=
 4 files changed, 94 insertions(+), 60 deletions(-)=0A=
=0A=
diff --git a/net/ipv4/igmp.c b/net/ipv4/igmp.c=0A=
index 7c69bdaaedd5..446c49db1adf 100644=0A=
--- a/net/ipv4/igmp.c=0A=
+++ b/net/ipv4/igmp.c=0A=
@@ -2498,7 +2498,7 @@ int ip_mc_source(int add, int omode, struct sock *sk,=
 struct=0A=
 	struct ip_mc_socklist *pmc;=0A=
 	struct in_device *in_dev =3D NULL;=0A=
 	struct inet_sock *inet =3D inet_sk(sk);=0A=
-	struct ip_sf_socklist *psl;=0A=
+	struct ip_sf_socklist *newpsl =3D NULL, *psl;=0A=
 	struct net *net =3D sock_net(sk);=0A=
 	int leavegroup =3D 0;=0A=
 	int i, j, rv;=0A=
@@ -2534,17 +2534,9 @@ int ip_mc_source(int add, int omode, struct sock *sk=
, struct=0A=
 		goto done;	/* err =3D -EADDRNOTAVAIL */=0A=
 =0A=
 	/* if a source filter was set, must be the same mode as before */=0A=
-	if (pmc->sflist) {=0A=
-		if (pmc->sfmode !=3D omode) {=0A=
-			err =3D -EINVAL;=0A=
-			goto done;=0A=
-		}=0A=
-	} else if (pmc->sfmode !=3D omode) {=0A=
-		/* allow mode switches for empty-set filters */=0A=
-		ip_mc_add_src(in_dev, &mreqs->imr_multiaddr, omode, 0, NULL, 0);=0A=
-		ip_mc_del_src(in_dev, &mreqs->imr_multiaddr, pmc->sfmode, 0,=0A=
-			NULL, 0);=0A=
-		pmc->sfmode =3D omode;=0A=
+	if (pmc->sflist && pmc->sfmode !=3D omode) {=0A=
+		err =3D -EINVAL;=0A=
+		goto done;=0A=
 	}=0A=
 =0A=
 	if (!add) {=0A=
@@ -2580,8 +2572,16 @@ int ip_mc_source(int add, int omode, struct sock *sk=
, struct=0A=
 		err =3D -ENOBUFS;=0A=
 		goto done;=0A=
 	}=0A=
+	rv =3D 1;	/* > 0 for insert logic below if sl_count is 0 */=0A=
+	for (i =3D 0; psl && i < psl->sl_count; i++) {=0A=
+		rv =3D memcmp(&psl->sl_addr[i], &mreqs->imr_sourceaddr,=0A=
+			    sizeof(__be32));=0A=
+		if (rv =3D=3D 0)=0A=
+			break;=0A=
+	}=0A=
+	if (rv =3D=3D 0)		/* address already there is an error */=0A=
+		goto done;=0A=
 	if (!psl || psl->sl_count =3D=3D psl->sl_max) {=0A=
-		struct ip_sf_socklist *newpsl;=0A=
 		int count =3D IP_SFBLOCK;=0A=
 =0A=
 		if (psl)=0A=
@@ -2593,10 +2593,36 @@ int ip_mc_source(int add, int omode, struct sock *s=
k, struct=0A=
 			goto done;=0A=
 		}=0A=
 		newpsl->sl_max =3D count;=0A=
-		newpsl->sl_count =3D count - IP_SFBLOCK;=0A=
+		newpsl->sl_count =3D psl ? psl->sl_count : 0;=0A=
+		for (j =3D 0; j < newpsl->sl_count; j++)=0A=
+			newpsl->sl_addr[j] =3D psl->sl_addr[j];=0A=
+		for (j =3D newpsl->sl_count - 1; j >=3D i; j--)=0A=
+			newpsl->sl_addr[j + 1] =3D newpsl->sl_addr[j];=0A=
+		newpsl->sl_addr[i] =3D mreqs->imr_sourceaddr;=0A=
+		newpsl->sl_count++;=0A=
+	}=0A=
+=0A=
+	/* update the interface list; an empty filter takes the new mode=0A=
+	 * together with its first source=0A=
+	 */=0A=
+	err =3D ip_mc_add_src(in_dev, &mreqs->imr_multiaddr, omode, 1,=0A=
+			    &mreqs->imr_sourceaddr, pmc->sfmode =3D=3D omode);=0A=
+	/* -ESRCH: no device entry for the group, update the socket only */=0A=
+	if (err && err !=3D -ESRCH) {=0A=
+		if (newpsl)=0A=
+			sock_kfree_s(sk, newpsl,=0A=
+				     struct_size(newpsl, sl_addr,=0A=
+						 newpsl->sl_max));=0A=
+		goto done;=0A=
+	}=0A=
+	if (pmc->sfmode !=3D omode) {=0A=
+		ip_mc_del_src(in_dev, &mreqs->imr_multiaddr, pmc->sfmode, 0,=0A=
+			      NULL, 0);=0A=
+		pmc->sfmode =3D omode;=0A=
+	}=0A=
+=0A=
+	if (newpsl) {=0A=
 		if (psl) {=0A=
-			for (i =3D 0; i < psl->sl_count; i++)=0A=
-				newpsl->sl_addr[i] =3D psl->sl_addr[i];=0A=
 			/* decrease mem now to avoid the memleak warning */=0A=
 			atomic_sub(struct_size(psl, sl_addr, psl->sl_max),=0A=
 				   &sk->sk_omem_alloc);=0A=
@@ -2604,25 +2630,13 @@ int ip_mc_source(int add, int omode, struct sock *s=
k, struct=0A=
 		rcu_assign_pointer(pmc->sflist, newpsl);=0A=
 		if (psl)=0A=
 			kfree_rcu(psl, rcu);=0A=
-		psl =3D newpsl;=0A=
-	}=0A=
-	rv =3D 1;	/* > 0 for insert logic below if sl_count is 0 */=0A=
-	for (i =3D 0; i < psl->sl_count; i++) {=0A=
-		rv =3D memcmp(&psl->sl_addr[i], &mreqs->imr_sourceaddr,=0A=
-			sizeof(__be32));=0A=
-		if (rv =3D=3D 0)=0A=
-			break;=0A=
+	} else {=0A=
+		for (j =3D psl->sl_count - 1; j >=3D i; j--)=0A=
+			psl->sl_addr[j + 1] =3D psl->sl_addr[j];=0A=
+		psl->sl_addr[i] =3D mreqs->imr_sourceaddr;=0A=
+		psl->sl_count++;=0A=
 	}=0A=
-	if (rv =3D=3D 0)		/* address already there is an error */=0A=
-		goto done;=0A=
-	for (j =3D psl->sl_count-1; j >=3D i; j--)=0A=
-		psl->sl_addr[j+1] =3D psl->sl_addr[j];=0A=
-	psl->sl_addr[i] =3D mreqs->imr_sourceaddr;=0A=
-	psl->sl_count++;=0A=
 	err =3D 0;=0A=
-	/* update the interface list */=0A=
-	ip_mc_add_src(in_dev, &mreqs->imr_multiaddr, omode, 1,=0A=
-		&mreqs->imr_sourceaddr, 1);=0A=
 done:=0A=
 	if (leavegroup)=0A=
 		err =3D ip_mc_leave_group(sk, &imr);=0A=
diff --git a/net/ipv4/ip_sockglue.c b/net/ipv4/ip_sockglue.c=0A=
index 90d0b5bee68b..c5ff545612e2 100644=0A=
--- a/net/ipv4/ip_sockglue.c=0A=
+++ b/net/ipv4/ip_sockglue.c=0A=
@@ -723,7 +723,9 @@ static int do_mcast_group_source(struct sock *sk, int o=
ptname,=0A=
 {=0A=
 	struct group_source_req greqs;=0A=
 	struct ip_mreq_source mreqs;=0A=
+	struct ip_mreqn joined =3D {};=0A=
 	struct sockaddr_in *psin;=0A=
+	bool drop_group =3D false;=0A=
 	int omode, add, err;=0A=
 =0A=
 	err =3D copy_group_source_from_sockptr(&greqs, optval, optlen);=0A=
@@ -747,23 +749,24 @@ static int do_mcast_group_source(struct sock *sk, int=
 optname,=0A=
 		omode =3D MCAST_EXCLUDE;=0A=
 		add =3D 0;=0A=
 	} else if (optname =3D=3D MCAST_JOIN_SOURCE_GROUP) {=0A=
-		struct ip_mreqn mreq;=0A=
-=0A=
 		psin =3D (struct sockaddr_in *)&greqs.gsr_group;=0A=
-		mreq.imr_multiaddr =3D psin->sin_addr;=0A=
-		mreq.imr_address.s_addr =3D 0;=0A=
-		mreq.imr_ifindex =3D greqs.gsr_interface;=0A=
-		err =3D ip_mc_join_group_ssm(sk, &mreq, MCAST_INCLUDE);=0A=
+		joined.imr_multiaddr =3D psin->sin_addr;=0A=
+		joined.imr_ifindex =3D greqs.gsr_interface;=0A=
+		err =3D ip_mc_join_group_ssm(sk, &joined, MCAST_INCLUDE);=0A=
 		if (err && err !=3D -EADDRINUSE)=0A=
 			return err;=0A=
-		greqs.gsr_interface =3D mreq.imr_ifindex;=0A=
+		drop_group =3D !err;=0A=
+		greqs.gsr_interface =3D joined.imr_ifindex;=0A=
 		omode =3D MCAST_INCLUDE;=0A=
 		add =3D 1;=0A=
 	} else /* MCAST_LEAVE_SOURCE_GROUP */ {=0A=
 		omode =3D MCAST_INCLUDE;=0A=
 		add =3D 0;=0A=
 	}=0A=
-	return ip_mc_source(add, omode, sk, &mreqs, greqs.gsr_interface);=0A=
+	err =3D ip_mc_source(add, omode, sk, &mreqs, greqs.gsr_interface);=0A=
+	if (err && drop_group)=0A=
+		ip_mc_leave_group(sk, &joined);=0A=
+	return err;=0A=
 }=0A=
 =0A=
 static int ip_set_mcast_msfilter(struct sock *sk, sockptr_t optval, int op=
tlen)=0A=
@@ -1286,7 +1289,9 @@ int do_ip_setsockopt(struct sock *sk, int level, int =
optname,=0A=
 	case IP_ADD_SOURCE_MEMBERSHIP:=0A=
 	case IP_DROP_SOURCE_MEMBERSHIP:=0A=
 	{=0A=
+		struct ip_mreqn joined =3D {};=0A=
 		struct ip_mreq_source mreqs;=0A=
+		bool drop_group =3D false;=0A=
 		int omode, add;=0A=
 =0A=
 		if (optlen !=3D sizeof(struct ip_mreq_source))=0A=
@@ -1302,14 +1307,12 @@ int do_ip_setsockopt(struct sock *sk, int level, in=
t optname,=0A=
 			omode =3D MCAST_EXCLUDE;=0A=
 			add =3D 0;=0A=
 		} else if (optname =3D=3D IP_ADD_SOURCE_MEMBERSHIP) {=0A=
-			struct ip_mreqn mreq;=0A=
-=0A=
-			mreq.imr_multiaddr.s_addr =3D mreqs.imr_multiaddr;=0A=
-			mreq.imr_address.s_addr =3D mreqs.imr_interface;=0A=
-			mreq.imr_ifindex =3D 0;=0A=
-			err =3D ip_mc_join_group_ssm(sk, &mreq, MCAST_INCLUDE);=0A=
+			joined.imr_multiaddr.s_addr =3D mreqs.imr_multiaddr;=0A=
+			joined.imr_address.s_addr =3D mreqs.imr_interface;=0A=
+			err =3D ip_mc_join_group_ssm(sk, &joined, MCAST_INCLUDE);=0A=
 			if (err && err !=3D -EADDRINUSE)=0A=
 				break;=0A=
+			drop_group =3D !err;=0A=
 			omode =3D MCAST_INCLUDE;=0A=
 			add =3D 1;=0A=
 		} else /* IP_DROP_SOURCE_MEMBERSHIP */ {=0A=
@@ -1317,6 +1320,8 @@ int do_ip_setsockopt(struct sock *sk, int level, int =
optname,=0A=
 			add =3D 0;=0A=
 		}=0A=
 		err =3D ip_mc_source(add, omode, sk, &mreqs, 0);=0A=
+		if (err && drop_group)=0A=
+			ip_mc_leave_group(sk, &joined);=0A=
 		break;=0A=
 	}=0A=
 	case MCAST_JOIN_GROUP:=0A=
diff --git a/net/ipv6/ipv6_sockglue.c b/net/ipv6/ipv6_sockglue.c=0A=
index 48dcd2487907..bde66915acbf 100644=0A=
--- a/net/ipv6/ipv6_sockglue.c=0A=
+++ b/net/ipv6/ipv6_sockglue.c=0A=
@@ -145,6 +145,7 @@ static int do_ipv6_mcast_group_source(struct sock *sk, =
int optname,=0A=
 		sockptr_t optval, int optlen)=0A=
 {=0A=
 	struct group_source_req greqs;=0A=
+	bool drop_group =3D false;=0A=
 	int omode, add;=0A=
 	int ret;=0A=
 =0A=
@@ -173,13 +174,21 @@ static int do_ipv6_mcast_group_source(struct sock *sk=
, int optname,=0A=
 		/* prior join w/ different source is ok */=0A=
 		if (retv && retv !=3D -EADDRINUSE)=0A=
 			return retv;=0A=
+		drop_group =3D !retv;=0A=
 		omode =3D MCAST_INCLUDE;=0A=
 		add =3D 1;=0A=
 	} else /* MCAST_LEAVE_SOURCE_GROUP */ {=0A=
 		omode =3D MCAST_INCLUDE;=0A=
 		add =3D 0;=0A=
 	}=0A=
-	return ip6_mc_source(add, omode, sk, &greqs);=0A=
+	ret =3D ip6_mc_source(add, omode, sk, &greqs);=0A=
+	if (ret && drop_group) {=0A=
+		struct sockaddr_in6 *psin6;=0A=
+=0A=
+		psin6 =3D (struct sockaddr_in6 *)&greqs.gsr_group;=0A=
+		ipv6_sock_mc_drop(sk, greqs.gsr_interface, &psin6->sin6_addr);=0A=
+	}=0A=
+	return ret;=0A=
 }=0A=
 =0A=
 static int ipv6_set_mcast_msfilter(struct sock *sk, sockptr_t optval,=0A=
diff --git a/net/ipv6/mcast.c b/net/ipv6/mcast.c=0A=
index 03138d1d850d..da456f006f85 100644=0A=
--- a/net/ipv6/mcast.c=0A=
+++ b/net/ipv6/mcast.c=0A=
@@ -400,16 +400,9 @@ int ip6_mc_source(int add, int omode, struct sock *sk,=
=0A=
 		goto done;	/* err =3D -EADDRNOTAVAIL */=0A=
 =0A=
 	/* if a source filter was set, must be the same mode as before */=0A=
-	if (rcu_access_pointer(pmc->sflist)) {=0A=
-		if (pmc->sfmode !=3D omode) {=0A=
-			err =3D -EINVAL;=0A=
-			goto done;=0A=
-		}=0A=
-	} else if (pmc->sfmode !=3D omode) {=0A=
-		/* allow mode switches for empty-set filters */=0A=
-		ip6_mc_add_src(idev, group, omode, 0, NULL, 0);=0A=
-		ip6_mc_del_src(idev, group, pmc->sfmode, 0, NULL, 0);=0A=
-		pmc->sfmode =3D omode;=0A=
+	if (psl && pmc->sfmode !=3D omode) {=0A=
+		err =3D -EINVAL;=0A=
+		goto done;=0A=
 	}=0A=
 =0A=
 	if (!add) {=0A=
@@ -485,8 +478,21 @@ int ip6_mc_source(int add, int omode, struct sock *sk,=
=0A=
 	}=0A=
 	newpsl->sl_addr[i - 1] =3D *source;=0A=
 =0A=
-	/* update the interface list */=0A=
-	ip6_mc_add_src(idev, group, omode, 1, source, 1);=0A=
+	/* update the interface list; an empty filter takes the new mode=0A=
+	 * together with its first source=0A=
+	 */=0A=
+	err =3D ip6_mc_add_src(idev, group, omode, 1, source,=0A=
+			     pmc->sfmode =3D=3D omode);=0A=
+	/* -ESRCH: no device entry for the group, update the socket only */=0A=
+	if (err && err !=3D -ESRCH) {=0A=
+		sock_kfree_s(sk, newpsl,=0A=
+			     struct_size(newpsl, sl_addr, newpsl->sl_max));=0A=
+		goto done;=0A=
+	}=0A=
+	if (pmc->sfmode !=3D omode) {=0A=
+		ip6_mc_del_src(idev, group, pmc->sfmode, 0, NULL, 0);=0A=
+		pmc->sfmode =3D omode;=0A=
+	}=0A=
 =0A=
 	if (psl)=0A=
 		atomic_sub(struct_size(psl, sl_addr, psl->sl_max),=0A=
-- =0A=
2.43.0=0A=
=0A=
