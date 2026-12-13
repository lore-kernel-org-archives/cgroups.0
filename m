Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797173132;
	b=P81LoDGtWyTRQW1mWr9o1BaRxlR78qYB4kyRnt5LluGIKm+erlW6C6qO0q2Piz+uo0ks
	 xsfHFJ8y90jE+V558e0NIGMr82GmSp8RTSyKbwkfWx2zXUeHq21W4i5+bMQp5qcPknJ3x
	 l4uBpW1fLOdva1/u9Y2T8qG+b7VW8w8AtpuIhgEadR2E4coH6R4L1GS9o7nO5OVKcY6hN
	 i3HYvxVa0fjHWQfeymKw1IfkZNU22YCsY0KxILZjK1oF0kdu8ooUht38pQLVHPX7Hg45y
	 I8g5KDyr5Dpo5B+JU3DcmuonJSWa1uQxlPhLmfrWVGEvdceMbJbuByKEa0v9t3WD7AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173132;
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
	bh=qw9Rqrx3zcM+O4drvGKxHTofivDR0/xPORoBEB8WN3A=;
	b=uDCUOBb2x2LPV/aAyArDoyDdjQZleHAB3DHp9jGoK0uOjuE5nXXJ8WYqAEpDISiJBo6A
	 i3+TZhGn38yv+JM4qr1anWY2mHvH8uDWSpoP4psbiaumuhY2ZxCu9+LQn0pJhtjqVBmzK
	 7iZmhDerXlWPlM2xU0DJRbJbadCd44izxr/mSFd8BwA5c58zzJcGMieJTCkZb0RdTUhyv
	 nfyxgeh5t02IyiQhqit6FjIlRA4/UOV8CST8pUnrXMwSgTdU+KmuP+RaaZ2zMB1v8+Afx
	 cs6x5S6DZ5GCEPeYUR9h15V2E4i6kYhbjQBebiEWZG2nJgW5xus3K7QvAYpu1sHk1Lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=T6EX9reQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.67
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19011067.outbound.protection.outlook.com [52.103.23.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3337606A69E;
	Sun, 13 Dec 2026 14:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3337606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=T6EX9reQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Po7JRV+tjlxkWTe3dcdRnPd6W1S63dN7R2TN+hl0M4amuzBpIGmn3+SmkrRRTlmlddb8Pf5eAGS4SG8J+agEQvDnI69rHdqEwbAqnf0qE51+9P/iSMpb6XzRdPMGY8n3wRxs5Klu2H0zTxXUihxhL0p7OS+AtRLTnNIXYGKvlxbRzh5Z8GcY92XR66K9hIxMEJ8kEodpJTO3MofTTbFsal6+2jD6igH15ruBu2vaokkO6hd0tsCkD3uoBqClnBg/iZNagenOph+0NP/0cIuoW35M7ufP4ZYQhnGIdML7dOVqJX8OMMNDU/wonfqPqTgjEyKZvp0ES9mbHVOuEObasw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=qw9Rqrx3zcM+O4drvGKxHTofivDR0/xPORoBEB8WN3A=;
 b=Nnutp1lhnfqCJah/2I311RsbZdypPDWSJJyHDHRC8TtyxNoRTEiQoCnkCR/ac7EknkPVuJphjaBrTRPUaUxNKR2rzra2kj9VN1RgDx9eIWsbSV3AXwLsvl8nWafigot9fbTUXAaj9fCuRCToVi2RT1zxj6tNRYcMw9j1MYq6gNaXvRni24YWTSiUo1QmgGdoVNQ7I5jp1ZcJx3llYODLtKrPo83n9Tn598cWkTkfuBrgcVMg10gjJwAbUaQc7Pyu1sFWqSbIdz9nyErROQwyTHR6Gy/9/JSr5kcRPmjGHAK9S3PTKthiBnHO0LeVl5tX/J6Ivl4+ltDgMSP/RavOfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qw9Rqrx3zcM+O4drvGKxHTofivDR0/xPORoBEB8WN3A=;
 b=T6EX9reQYTRyvK8B+QorAYNBcN4ZiFm8dk0ztOPUXj0yuccgkp0wUpLhIMAL3VIooFEhr1vXK10R9cDBLyUAjYy1QfUIvf1+yD+Fl3OGN+VXMWyCOFIYAjgbXR9xovI/B3G1wCJq58op/4dKgFtN2CYWRf5vC+OOeZsHi+JHROvBoepwt1vCUGJOImzl+2UguX1nv50h0wnlhKFd1/BG9tMyrlX05+NUmrSucmhZQlBFO78O0fQ9f3CfPyIhh6Ga3+H5E8iNMu+BO7iUKM9f1yLSdtaEjhzUiKWJKKuT81IAD1QIJZVr+ITjX0iHlgKnehVqac/zm3/SD2MYWse7FA==
Received: from DM5PR05MB3292.namprd05.prod.outlook.com (2603:10b6:4:42::34) by
 PH7PR05MB9251.namprd05.prod.outlook.com (2603:10b6:510:1f0::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Sun, 13 Dec
 2026 14:45:29 +0000
Received: from DM5PR05MB3292.namprd05.prod.outlook.com
 ([fe80::6b3b:3284:92d5:791]) by DM5PR05MB3292.namprd05.prod.outlook.com
 ([fe80::6b3b:3284:92d5:791%5]) with mapi id 15.21.0688.011; Sun, 13 Dec 2026
 14:45:29 +0000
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
Subject: [PATCH net-next v3 2/3] net: multicast: account socket memberships
 and source lists to memcg
Thread-Topic: [PATCH net-next v3 2/3] net: multicast: account socket
 memberships and source lists to memcg
Thread-Index: AQHdixCYJhi6NGJvukOYsxoiMlUAxw==
Date: Sun, 13 Dec 2026 14:45:29 +0000
Message-ID: <20261213144523.2577371-3-x-professor@outlook.com>
References: <20261213144523.2577371-1-x-professor@outlook.com>
In-Reply-To: <20261213144523.2577371-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM5PR05MB3292:EE_|PH7PR05MB9251:EE_
x-ms-office365-filtering-correlation-id: 3a5eb5f5-b107-4688-7b6f-08df5927bb60
x-microsoft-antispam:
 BCL:0;ARA:14566002|8062599012|31061999003|8060799015|19110799012|38102599003|25010399006|4140399003|51005399006|12121999013|24021099003|15080799012|10092599007|24121999003|22091999003|11091999009|21061999006|41001999006|40105399003|26121999007|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?PTeRykDoKcGBNptTnxJNvweb+JzUgtWqqL5ERnCJid8wSmojSiuMOVBIh5?=
 =?iso-8859-1?Q?D+iC8ySoGlssj3dDKYFlcUk+Wb4WlkQK+UUyJ7ktQHbeamMnBpOVAM56VW?=
 =?iso-8859-1?Q?dnQoLFYeXrtPDfYbynWiS7oFH2PZ0ca7vH3w26BjxNDa8Mq31Epc4F6VNH?=
 =?iso-8859-1?Q?Zm/iIN0jmpRmqaBs37Uv5ba+foJTk0bXXywhvBh2zw56lDYsSttKOdeecC?=
 =?iso-8859-1?Q?iM3Qz38qmE/ZD6LJotATy/3uxZOywKB61bsT15H+CNYfSKXNGVV8iLGvoB?=
 =?iso-8859-1?Q?gFIWqCqtikgJe5Xn6rmp2C1qIh7/D5IznaG823JLk0g4HeRbQa/JrAesdD?=
 =?iso-8859-1?Q?s4q6KnH6FzSutcczHVNpuBa2xhyqET4nrjK0NXRagjJexowT/K+fONXq2A?=
 =?iso-8859-1?Q?/kUz8fRvohJ31RToMF0pRh/N/4xjtqMmVg7whHnRIPMoybSCY6wfHE89Wv?=
 =?iso-8859-1?Q?holXKLawbX40Qb6xPA7k2YrRvlrkALFcp0HfFhfGT90rEPSA+ZM0pNx3At?=
 =?iso-8859-1?Q?Bumdau+gE1QMUtc7JK4tnlC5CjfANS3N+lHeqz2aQaMgrbu2EsprnUoLUo?=
 =?iso-8859-1?Q?khBAHyEzlJ4EGK3xaNsAG/inyPPKccoREtbGoYYvGmaj7rywkoA3uTcGmJ?=
 =?iso-8859-1?Q?zN4bCrwDkNaB2Zt0/safiffO0eUEbFFn4YSsX0Im1wJCbYqp441I1yah4H?=
 =?iso-8859-1?Q?vGHdSf0/B9kdr5A3YfAtxu7kELKhQR5/FVBNSOvFJ/jqW6wSs2jrpKVlh2?=
 =?iso-8859-1?Q?ttpizUzF2VoJ/nQCYxtW1Jb890aQh11Uffw5bgs32Ji3uE7+gNnJN531xj?=
 =?iso-8859-1?Q?fVO70jFOt289AFX/trU/erugypjX1YDe1rw/JtgET5XhWeVK56nZpjqZnJ?=
 =?iso-8859-1?Q?IQWI7kV+0DdGuEZ+kjMJ2iKeDddypcvlkcPH/UGiVFUAZbOG71YLMrHY4V?=
 =?iso-8859-1?Q?lTxYUPWwRY2fDzbkVl521Bi7WYWljc/MwP+3Omoc6Nzabqk3zdm3UAtS/R?=
 =?iso-8859-1?Q?j+RZPio73u38zS2aI+/dA6CWnI3pf7jDjpjjfq9smHEzTtkFtBAkLTwume?=
 =?iso-8859-1?Q?Urxn065AM82IXq1h3iQenB3R1iNqtRLhvlWpUyxuYUErRzFiRzBb0yAGUB?=
 =?iso-8859-1?Q?RSwFtd1wQJy3XyEid3ydQgILL6c/eriVXOmRUh++FnI0NXQxD0EdKBPwmw?=
 =?iso-8859-1?Q?sRLGwCIqvcfMnr2qtuTzrp63LwLgL5nxOBpEzs9NgLsdyHPKg7wpVvN+Td?=
 =?iso-8859-1?Q?U6JwL46vEsC3oBTTzgnBzbaF8YFfjun61izbuRPJM=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?yV1lapOHvmLv+eY/UqjkkAX90Rm5uUCAwIizljfzgRDkc6B7PHlnEOQ+bk?=
 =?iso-8859-1?Q?qTSr6hbOiOtvVnNg77bt4alZaUkFuDjARWdT6lzUR/7cLhaR96C0slHMXc?=
 =?iso-8859-1?Q?QBM6VxYGsXM3MradqW00oDKBI6xK4NHRo23tNZEXxwrAGjDe6BHLGv7CSj?=
 =?iso-8859-1?Q?JWefxfZKuR0QwdtmYrOwdxcOrDTkE/EjmffY6AaKSQFGk/LejHUHElsYP8?=
 =?iso-8859-1?Q?qvEiZ2hkivS9ral958jDyWbU+uMTXNo9af5YabZiM7vFOn8ZOETNpxPK3j?=
 =?iso-8859-1?Q?BBKN6bJhqlQASHowTC/ro4q27TYdpVRrJCr3kPVeKYEuV3EnqplwWxqcCM?=
 =?iso-8859-1?Q?m2m21EeZHttvxAXygFcthBWUoiyzz8lgQNRLDzg8uIAsmBHjY3I4qlFgHq?=
 =?iso-8859-1?Q?NHN5F/RmRonqgLIL8UQWerUIzNWCW3OlNEJ7lCGU5NjSBTOm4zAoylllTy?=
 =?iso-8859-1?Q?MdRjicPMD14Kiz9/4otogwWVoGEufRvWZ1QSmAMopKEkqEtSHkHa8msNL7?=
 =?iso-8859-1?Q?EOG3BtVI2r92zVfBD8NtOhRxQIEmQdU1Up2aZjQJvnVx6lKWoT/BHlchOr?=
 =?iso-8859-1?Q?CPRlDRRjVJM4UfC5DqN6QhxbIXzfS8UKs5k5tmb/gmMAAls6yuBovgQzyl?=
 =?iso-8859-1?Q?dzNO00ujdAUaIjnD7KetCj6wTqfVTxs1jZaqHys41CkkUYe+8EHzClynIZ?=
 =?iso-8859-1?Q?ds3uk1X2NgtNRB7STzAQIPnTTOpgZ1RHfm9+Qj1wJpgrlMVpMMuS/fGA9b?=
 =?iso-8859-1?Q?onfh7etMaaLdZl2xI2MWBtGuabhVy48DUrp0tys8/EdF57WIWxdt+KviCh?=
 =?iso-8859-1?Q?JkRbAnv+HycFmBUbajoPcYPhgNC1TuAz0bp1tD2C2QXjO+zmaSqYgQB6Dg?=
 =?iso-8859-1?Q?XdpvlXJE+6SgOvvb9QcjNl35J4NWAVhpFbn3Xm2Qra2NFT/JlF84l3Nva2?=
 =?iso-8859-1?Q?ZHmiHZqRK9fmox5J5C8EeFzmwQJPqNSl95SVW32qyiU41PAsSO50CE4j0z?=
 =?iso-8859-1?Q?DVKP80sO0Foozhv2ysWoLbPoJynuLJnIG77itob8EiT4l+X46Y0o1cVcQg?=
 =?iso-8859-1?Q?tCM1IkIPwkYihNMERzvOeSgR1sTaKREisFYRuVwb9B8WZBrgz/byGlBe7J?=
 =?iso-8859-1?Q?IGxOmdteZa3RvnfHyf4oC7s6/iuUZbrkTUp0LyOI5DKyrMn9h+bokGErsO?=
 =?iso-8859-1?Q?N5wTWwpO0e5kGbp9zwWVN8iWNAtDwaG5m1ZPvP5cZxNdTQtptyTE8egG97?=
 =?iso-8859-1?Q?J6JahRebGN9NQIypy+d4ZzZuAQGR+o+90nRyxwfgdA5RWOBKrJMtxFORwe?=
 =?iso-8859-1?Q?XFmAm0EtbBVUzGXkL2zNQS5Gwb61miCKpBLbYbmADUHjE1WXiRikiyVg25?=
 =?iso-8859-1?Q?eBvRKh7JNRHJ7vkfhRMO15+e/A4yMeq6/+KLUxbPol6PM/luc2jrIdxKuw?=
 =?iso-8859-1?Q?+V/kuW5ku1ankDY8?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a5eb5f5-b107-4688-7b6f-08df5927bb60
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 14:45:29.2036
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR05MB9251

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
 net/ipv4/igmp.c  | 8 ++++----=0A=
 net/ipv6/mcast.c | 9 +++++----=0A=
 2 files changed, 9 insertions(+), 8 deletions(-)=0A=
=0A=
diff --git a/net/ipv4/igmp.c b/net/ipv4/igmp.c=0A=
index 3c414524d53a..27ba0cdcc342 100644=0A=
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
@@ -2564,7 +2564,7 @@ int ip_mc_source(int add, int omode, struct sock *sk,=
 struct=0A=
 		} else {=0A=
 			newpsl =3D sock_kmalloc(sk, struct_size(newpsl, sl_addr,=0A=
 							      psl->sl_count - 1),=0A=
-					      GFP_KERNEL);=0A=
+					      GFP_KERNEL_ACCOUNT);=0A=
 			if (!newpsl) {=0A=
 				atomic_add(struct_size(psl, sl_addr, psl->sl_max),=0A=
 					   &sk->sk_omem_alloc);=0A=
@@ -2608,7 +2608,7 @@ int ip_mc_source(int add, int omode, struct sock *sk,=
 struct=0A=
 =0A=
 	i =3D psl ? psl->sl_count + 1 : 1;=0A=
 	newpsl =3D sock_kmalloc(sk, struct_size(newpsl, sl_addr, i),=0A=
-			      GFP_KERNEL);=0A=
+			      GFP_KERNEL_ACCOUNT);=0A=
 	if (!newpsl) {=0A=
 		err =3D -ENOBUFS;=0A=
 		goto done;=0A=
@@ -2701,7 +2701,7 @@ int ip_mc_msfilter(struct sock *sk, struct ip_msfilte=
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
