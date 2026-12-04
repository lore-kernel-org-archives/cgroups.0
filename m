Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796426215;
	b=sKuNllYvDvrpGq+4cwX+OGbJxjBFsvkNvVaTZcK0LEnQeqXGBNJTECSUAtShzOtUZZyM
	 finq6gwLziSHjp5e96jnMz0UNDJ9MYOOpdXfrQVVd2EF+IiM9dtozjtMx1SfAbWxcEAV3
	 rYLR/JFXktI5cY9ThHSQA/kVjT+i9wB7XXimCmSTlA6CFIHG5T8VP+a3FpbL8+lOzbgh8
	 bW8AYjF33z1gJmabU+xQfRsj3Uu4RmIzuOzPXMlD3nemWCDxXKrwXY6YKcNV2SM2tyJvw
	 22EZ6IOw8ycq6YT5aIfiEb4EOvaRh50SHcVcA9MSHGPxJaCYVBowpL5Mm0IRv7fgYqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426215;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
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
	bh=7S67EhtFY/DATwF0TUc7E6JhHSrRwRh6Rl6wOSDObO8=;
	b=DuYZELJ5sRCwMcUFWBaJUe3AoMOpbkhoOFrhcZABH/LgBXZnt3nO87oU6ikd+luFPzzj
	 xWDmrkExx/etbHsMarPwFikgkKymTd7LChzbQBShLXMk2PLAwBNVeXMBPr5DTQl5IBJYQ
	 p+SrhajKzurHaELxgF8zKrI/uO3faU5QkgteAWPSPhU/nuMLyYRjvAvkn/8VzA8MvBK2A
	 RhKpgArxAENPSgNTJXYaFxtzO6GPAsBp6TGJhM7A+DQifob382rS6le1PhnNHPA3EARPd
	 k2qOatN7zHQEIfqz0GjQaR8j5QIwhE4GZiU6DgmkcduwqUADBD7MilwYyew/f//XERw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=i6N77nwV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.2
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazolkn19010002.outbound.protection.outlook.com [52.103.33.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CFF4606A322;
	Fri,  4 Dec 2026 23:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CFF4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=i6N77nwV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RJrXXL1XtbvIplNZlUYHuR7tpVQpc8vnUAoMx2h2tnzFQCiVniQS2XEGiaDPYLrM/Rc+0pXtoEvBxkKeonyOD8aCXcAMZHdEfI5iB+SD1efuKfL0ZMyek/y+YbibMyFODBnu9WR/zDrahmk7iemzTlpts7DcDAnY95Ze5f4iKrkHuWZZ+cKRZeQfeEcg3MYPB442XF2QGJB+a+9PXbC7rsLDLuWVdHKpdUAcsw4VkpP/QWY+bXdEgXrb0vxA39xcGXzUrJ3FqYVMFiwgaLHRDNIB1O3ej+GTFRrPZXiN17W1hIp2Zh5WGbgaIlFFEm/z4gXNuYRg/ewOGUNfo7A5yA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7S67EhtFY/DATwF0TUc7E6JhHSrRwRh6Rl6wOSDObO8=;
 b=nsZpPYGYM1+Ibr8oeL7Uf9Oylj25GBBRbt0LogSkZ6nNqQW86Kyhu4bYAb2Y5O27xv8idFKacKa8u3vH2D3COrOyARG9tv+6xQPh3YvZHJKiZ73Sx5MVlZw4dNpklhrJPzU9NgwNEeAhY9glcQskMcXnrO27JIStn426N6UfiAJF5XguZlVnj65v3CGLYBNTu/08sAg9qEg4P55dwaVyi+SZtMnZFyMyISqqedAbyScVMKlHH44iX4r8tR/4kDYnbjIamhL4pMoG+uJos/mBdxrML0Rm1Mt6viH4IR5r8mBcUl5VP6qsf3tsLJcJC6bphQ7vqgCHtBFRie4XclGF+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7S67EhtFY/DATwF0TUc7E6JhHSrRwRh6Rl6wOSDObO8=;
 b=i6N77nwVdsOAwB+UCXrgpHyfmP5CSAvM0sgDAXYHuNKBVBHmR1ZDTV4N6y/x0GdyZSsUpGWXb1oXzC2DNXnVaSNy0XgomdOHJerDmvcdKBe2a93hTs6Yj+ORt3cO7z62Hn+tSZpWIjB84xbInjXAKgOCcKRhZljm3Tocp9jMNxzTVBvBe18wtZ18D2kFZdKymDkXdchC7O9O3RiNXyJoAtx70IPAo31dNAMc03fF4ALf74HfmcCtfP7/o6fL82PkM1J67vKnbz/Pda2zdFlfk8owEY/ouGOQfno8Si39rvh10cKyG0V+UoOM5/AqRJwBs/OibJZTukhPDb9PJ8/USA==
Received: from AMBPR01MB11979.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:6f6::9) by AMCPR01MB965182.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:77c::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 23:16:53 +0000
Received: from AMBPR01MB11979.eurprd01.prod.exchangelabs.com
 ([fe80::32ad:fd3e:e613:3101]) by
 AMBPR01MB11979.eurprd01.prod.exchangelabs.com ([fe80::32ad:fd3e:e613:3101%4])
 with mapi id 15.21.0688.011; Fri, 4 Dec 2026 23:16:50 +0000
From: Espen Tveit <espen.tveit@outlook.com>
To: Shakeel Butt <shakeel.butt@linux.dev>
CC: Tejun Heo <tj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>,
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>,
	Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan
	<surenb@google.com>, "T.J. Mercier" <tjmercier@google.com>, Usama Arif
	<usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>,
	"cgroups@vger.kernel.org" <cgroups@vger.kernel.org>, "linux-mm@kvack.org"
	<linux-mm@kvack.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 12/12] cgroup/freezer: don't hold cgroup_mutex for
 cgroup.freeze
Thread-Topic: [PATCH v3 12/12] cgroup/freezer: don't hold cgroup_mutex for
 cgroup.freeze
Thread-Index: AQHdhEMQxDk4ugQ5Y0a/PsgdfcxDVw==
Date: Fri, 4 Dec 2026 23:16:50 +0000
Message-ID:
 <AMBPR01MB119790E74A4DD3605C1479FD8E54A2@AMBPR01MB11979.eurprd01.prod.exchangelabs.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AMBPR01MB11979:EE_|AMCPR01MB965182:EE_
x-ms-office365-filtering-correlation-id: 4c4f84e0-18e5-49b2-ce20-08df525cad16
x-microsoft-antispam:
 BCL:0;ARA:14566002|31061999003|12121999013|4140399003|15080799012|15030799006|25010399006|19110799012|8060799015|8062599012|39105399006|24021099003|3412199025|440099028|4295299021|102099032|41105399003|40105399003|18071099003;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?fkwZO9znS8uJZhacGooUDgHmJ3P5rQWD/n73YOC3SLnrjZjFHBzfUOX+57?=
 =?iso-8859-1?Q?P5NCpV5m+qEqhxkVLYINdjmEl2oUd5Vv08rNwLtU1KqOIZ9mhqwpSjr6OY?=
 =?iso-8859-1?Q?prYCULFvDvk55AnStIeLJGlQkWqUR55UytzuQV0B9ayH/CwQD7d6IGqg+C?=
 =?iso-8859-1?Q?1GYddbvpmxZ4XzBO2Ypcb9iubQSNPafeHEqmhF2wInoTRu19SkpKZ5yoNF?=
 =?iso-8859-1?Q?wRTtbV+okz7OKqjYb6nLMQwv1qEnUXppkLvGg0muyy1gQYgzpQcY65OYhh?=
 =?iso-8859-1?Q?cOGrszA/9taV6yIbUSXVzmUWbmoM82cv6E9ChV90yFOlJXcI7meinGFHvs?=
 =?iso-8859-1?Q?rBqmepknp3YgdQQwFIQUL/1ZE/dr0jo3UNcwenf9481e7dpKcEtoFJk7D/?=
 =?iso-8859-1?Q?8uFgejTDTjgLY4JRTn3NGXiBM4FJsocDB/LFAE50662vaDcteWispRaWwK?=
 =?iso-8859-1?Q?WkBJHTQPROM1gKm81cpj9ZkBkrTxbPppSZm3ly+KvcKuLJMMcgEy5nxld1?=
 =?iso-8859-1?Q?jKIVssTvwQIWChadkDPHYJGQfxkqnpzwAoIHnauwNSHzkGJ1tQcIGeWbhe?=
 =?iso-8859-1?Q?58zKRs2k9KO8+OwdhknrkObx51fq8x3HoX0DyxGWid0dufejs66axf+OMr?=
 =?iso-8859-1?Q?Ysu7NZecpDAXWdz2hLwdArXfpXDc+J1+b/H7KlFFVGFUwXwTgdvGHOcV2f?=
 =?iso-8859-1?Q?VPiWuXPJKnF/oAnd3yNhDc9GBaQ5rvFBkZJOBCNIZ3OJ4GbpizA0FFMADk?=
 =?iso-8859-1?Q?dI395Zjw5N1DQUjoNQkrQJj4WhrQSBtO7gmhH2qj87x1vriGxbRvGUsOgJ?=
 =?iso-8859-1?Q?GKZuZ6MCPOb8j97MChHP+tMQE6PMypJefYqmgLU/WLPvK44JiWalC/JaHU?=
 =?iso-8859-1?Q?CqYaOZPglg1dxshj3uk5ETF9jC0j2sKIp8PQ8rExGuj3zYb1lw0M4pm5/t?=
 =?iso-8859-1?Q?F7qBVbgfzzEDilLDLxGWgW9IorWD9+UIuNVI7dg2ewCO2ajQGgYP2aLqsf?=
 =?iso-8859-1?Q?5LQA8qreOQ9oWPPx0B5UH1bfrVuBs4j3fscAj/64JPaYhRoWKooIxsmZiL?=
 =?iso-8859-1?Q?FPGHfoq532i7zwKB8bqObQ55MSUB9EtddSiCUCxximPB?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?FIe0iZm0G+aFKuEKWUTrOIMMk6wVCuKPS6n2vrkhLPqwPRTSgzRS7jo8XM?=
 =?iso-8859-1?Q?CTOuDfJ5iewr10mVzv4trR06khMb+qy1C0zun8mj1by2D4LrmGx+vORX6k?=
 =?iso-8859-1?Q?P2SJ09I2uMYEXhQyvwgkK5qv4Qac/uOwjOnLdruUyLcnTWDG/BIhqGvyc9?=
 =?iso-8859-1?Q?XxlvK8Ql/Of3/Y8pxP3lIR6z2wUPd8VQNAGUoEib94GMgQfX9Az8dI43/1?=
 =?iso-8859-1?Q?7zieqaoOntkEgo0kkE0f2fAKZjPjxcoiIpqhR9Vj85R7zh6BX51prRJqRQ?=
 =?iso-8859-1?Q?1gT404xhpK2MoOeqKByqsjuQ6Xb8Ulf5rnImALfTsqJ3BT3EZ0wE0KJBX0?=
 =?iso-8859-1?Q?Asw/jPbEnO6yEtI0uzRhmwZ2IoCvf8bwUZDDGlCAlk5BSWnI+sbiccyPNm?=
 =?iso-8859-1?Q?mTpGJCSXFoxuTrXgfyjMAVEOSeYDPkxv1VAx7ZJ6qVPHCaZNkU9/qj3Xg5?=
 =?iso-8859-1?Q?Qd0bxM/im6SroYbW5CqYk4IxrsEuJ8/7SyLzFkWTTxOZfp3bweVeJoTeqx?=
 =?iso-8859-1?Q?6OHO72lSUzjm2VZggnffG8aJMEC6EhpgpsRMCNKZKVjbjUxDlaKK9aZvoi?=
 =?iso-8859-1?Q?Ou4W0RmW7kq6xbXGBVnM7iu1nclpQlxxHiwh152pW/j8yHWJaDCKdmJOPv?=
 =?iso-8859-1?Q?z4DysSOMitJ/H6269oaNlGBnRMBhhPmAh3Y9FnjKyprKiGQSgKJhkxoHz5?=
 =?iso-8859-1?Q?FTXbf8g2B2e5vNwUqiaRL356eilGEPSBNmnOTSCkJGok81XMzqOOskDI7g?=
 =?iso-8859-1?Q?X3hqLImd0YwG8i1STqpuJV9PFzFLDNudpHOYvIEs++P/TAkLctVWsG/caz?=
 =?iso-8859-1?Q?zv3P4/uovKaKqASVNa2XM6UtUP44c64rh3Neg+uDrFrqSlzVWBXgkvIMfX?=
 =?iso-8859-1?Q?cXcF3dXYZCY1Ek+SSnLAB6aCqVgt7VNE1E6s81LGByuDCyjotqwrQfXgEE?=
 =?iso-8859-1?Q?C/OFI83cMxVP6dkOdeYawAoNzEiLJjYe4J+kUrCa4fRCQ4bGIAZHBFB8RT?=
 =?iso-8859-1?Q?LrSqYHz/CGkZ12u9Yiti1MClVEfnQrdQL4P2rpStVU6xDMKRyq/ta1hQKV?=
 =?iso-8859-1?Q?In2zSUOAc/m5CHYrQUbmum/ISmkrohWWxqCnM5IkkRq7mI6nVxjXuszGoK?=
 =?iso-8859-1?Q?nCdRfHffxbAW5XaN/xF8tRN6WH7fo+m9nj06s4dymoPid5Mvlvk7TTP/lS?=
 =?iso-8859-1?Q?/jr6/Ni360NAEegV75/pG/+Bx0osNmdnDnzTGcQtaTcRleBfIMSIyVuX9g?=
 =?iso-8859-1?Q?vVQBcF8Ubrl2FT71T2x2kXZJ5e+ZDODZZjCzjVCbWKncZ+QG4I1+AloT4O?=
 =?iso-8859-1?Q?qq4QIMYbdNueL2nvNsD+pIohZ09WJJxtkTZBW2c7Y/IMm4CzZxUKXTQe5e?=
 =?iso-8859-1?Q?TlFtmOHdcGH7PBGuT/FixNEZiP0y+v/hcfqn11iaUKL8qO1qihSeLJnl9N?=
 =?iso-8859-1?Q?2R3Tnu4GtGJFVd4q?=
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
X-MS-Exchange-CrossTenant-AuthSource: AMBPR01MB11979.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c4f84e0-18e5-49b2-ce20-08df525cad16
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 23:16:50.4103
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMCPR01MB965182

Hi Shakeel,=0A=
=0A=
While experimenting with a TLA+ solver (warpspec) against patch 12, I=0A=
found two races between pass 1 and pass 2. Details follow (LLM-drafted,=0A=
cross-checked against the patch code):=0A=
=0A=
On Fri, Dec 04, 2026 at 10:40:41AM -0800, Shakeel Butt wrote:=0A=
> +		dsct->freezer.e_freeze =3D e_freeze;=0A=
> +		dsct->freezer.walk_seq =3D seq;=0A=
> +		cgroup_set_freeze(dsct, e_freeze);=0A=
> +=0A=
> +		if (!cgroup_is_populated(dsct)) {=0A=
> +			if (e_freeze)=0A=
> +				TRACE_CGROUP_PATH(freeze, dsct);=0A=
> +			else=0A=
> +				TRACE_CGROUP_PATH(unfreeze, dsct);=0A=
> +			cgroup_update_frozen(dsct);=0A=
> +		}=0A=
> +		spin_unlock_irq(&css_set_lock);=0A=
...=0A=
> +	rcu_read_lock();=0A=
> +	css_for_each_descendant_pre(css, &cgrp->self) {=0A=
> +		if (css->cgroup->freezer.walk_seq !=3D seq ||=0A=
> +		    !cgroup_is_populated(css->cgroup)) {=0A=
> +			css =3D css_rightmost_descendant(css);=0A=
> +			continue;=0A=
> +		}=0A=
=0A=
1) Permanent CGRP_FROZEN=3D0 after freezing an ancestor with an already-fro=
zen child.=0A=
=0A=
Take A/B where A is unfrozen with 0 direct tasks, and B is already frozen=
=0A=
(CGRP_FREEZE=3D1, CGRP_FROZEN=3D1) with one frozen task T.  So=0A=
A->nr_frozen_descendants =3D=3D A->nr_descendants =3D=3D 1, and=0A=
cgroup_is_populated(A) is true (via B).=0A=
=0A=
  CPU0 (echo 1 > A/cgroup.freeze)          CPU1 (migrate T out of B)=0A=
  -------------------------------          -------------------------=0A=
  pass 1 on A:=0A=
    A->e_freeze =3D 1, walk_seq =3D seq=0A=
    cgroup_set_freeze(A, true)=0A=
    cgroup_is_populated(A) is true ->=0A=
      skip cgroup_update_frozen(A)=0A=
    unlock css_set_lock=0A=
  pass 1 on B:=0A=
    B->e_freeze already 1 -> skip B=0A=
                                           migrate T from B to outside cgro=
up C=0A=
                                           cgroup_update_frozen(B):=0A=
                                             B stays CGRP_FROZEN=3D1 -> del=
ta =3D=3D 0,=0A=
                                             does not propagate to A=0A=
                                           cgroup_is_populated(A) is now fa=
lse=0A=
  pass 2 on A:=0A=
    !cgroup_is_populated(A) is true ->=0A=
      skip A (never calls cgroup_do_freeze(A)=0A=
      or cgroup_update_frozen(A))=0A=
=0A=
cgroup_freeze(A, true) returns 0 with A having CGRP_FREEZE=3D1, 0 tasks, an=
d=0A=
its only child B frozen, yet A stays at CGRP_FROZEN=3D0 until something els=
e=0A=
re-evaluates A (e.g., a task enters A or a child changes state / is removed=
).=0A=
=0A=
2) Transient CGRP_FROZEN=3D1 with a running task on unfreeze.=0A=
=0A=
Take B frozen (CGRP_FREEZE=3D1, CGRP_FROZEN=3D1) with a frozen task T2, and=
 an=0A=
unfrozen cgroup A with a running task T1.=0A=
=0A=
  CPU0 (echo 0 > B/cgroup.freeze)          CPU1 (migrate T1 from A to B)=0A=
  -------------------------------          -----------------------------=0A=
  pass 1 on B:=0A=
    B->e_freeze =3D 0=0A=
    cgroup_set_freeze(B, false)=0A=
    cgroup_is_populated(B) is true ->=0A=
      skip cgroup_update_frozen(B)=0A=
    unlock css_set_lock=0A=
    (B now has CGRP_FREEZE=3D0, CGRP_FROZEN=3D1)=0A=
                                           cgroup_freezer_migrate_task(T1, =
A, B):=0A=
                                             !CGRP_FREEZE(A) && !CGRP_FREEZ=
E(B) &&=0A=
                                             !T1->frozen && !JOBCTL_TRAP_FR=
EEZE ->=0A=
                                             returns early without calling=
=0A=
                                             cgroup_update_frozen(B)=0A=
=0A=
T1 runs in B while B still reports frozen=3D1 until T2 leaves the frozen=0A=
state or pass 2 reaches B.=0A=
=0A=
Moving cgroup_update_frozen(dsct) outside the !cgroup_is_populated(dsct)=0A=
check in pass 1 (css_set_lock is already held there) closes both in the=0A=
model without double-emitting the trace event:=0A=
=0A=
		if (!cgroup_is_populated(dsct)) {=0A=
			if (e_freeze)=0A=
				TRACE_CGROUP_PATH(freeze, dsct);=0A=
			else=0A=
				TRACE_CGROUP_PATH(unfreeze, dsct);=0A=
		}=0A=
		cgroup_update_frozen(dsct);=0A=
=0A=
On freeze, A transitions to CGRP_FROZEN=3D1 in pass 1 when it has no=0A=
unfrozen direct tasks and all descendants are already frozen; on unfreeze,=
=0A=
CGRP_FROZEN is cleared in the same css_set_lock section as CGRP_FREEZE so=
=0A=
the fast path in cgroup_freezer_migrate_task() remains valid.=
