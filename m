Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796436632;
	b=0MUJOKqCzZyROo6jniTboMsZEzVZ/TpB9Dt7OQDdqiiNl0Lf9GVNYnGlpo+WgBPvcvrW
	 e+Zec8z0+owNs4bJnae+Pa9PrUCmxfTs2TXYaD9qcoRH5qAzRYOijamQNXq87NYKEagq1
	 X94GU30XYNR9e9R9YNBU4ja8zL/g2PYj6za+xw67fk42DHVldqzBxwMuBo0SSz4p/WEHi
	 xt1uwGPEtGcFG7Jt+vRn9UQ/LQVFIY17TD6UeYOZy3RyaW6nP8Qb/rLE98OpiIT7Bah8A
	 ATcVnf0aJrAoPMxkWFmzSyMa+nLo3VyAcWccpSr24Bk5u7JPrBOLK0KMsRmGxIbhRvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796436632;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-exchange-messagesentrepresentingtype:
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
	bh=RWBDJvgepQBYSlDJ8JuDMz70Jqc8UcrOPs8aynALC6c=;
	b=qVf0yaPda5oHijR+2aAZaaNDllwjnmqAa6kE5Z9Gq3kUBtkN4WkRA/4BWhpI4+QLhtrM
	 l5tRuvlBncP2/nhW+W/whAv2GUugb8++m/Z0EQHLa44Goq6bsNJWlKExKuHhODu+2rFih
	 D2ux69u5qR/8RcxAiv80VRrVwidp2T8eQ3+GLawQDBrMBveUHTEdDwR2yVYlO2o8JLiKO
	 gHI79t6eC/CDIbNU7sPKHVR89v9/D/55F05pjuyUV10VhO//x2kxapRVI2D5HxfivFO8J
	 1XwavLoBotRZpWTdJR0uvauG/M2/xWJgxH4kPJYHSc9tX9AfsCjVlKKTDRyOgKHVtgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=n+7ItN9B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.84
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazolkn19013084.outbound.protection.outlook.com [52.103.33.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29044606A322;
	Sat,  5 Dec 2026 02:10:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29044606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=n+7ItN9B
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zFn1hgUHSGjt2RR39srNAZCtwH0N39PX6OLFtZfScAr6kg0jClcSOcc7JJL/SJr71jGS6UKHvgpwkkUww9x/FwA6Hvg/utNrvTVMeNcbEU4Dcj8zNh9O8I45KM84aA36QPurDwwFbdYOrWdvpdGlzLT6crmVHuD1D6TGBNMJxVcSWYJxR1mcqe9DzFg4dqIeNd40bkBg9fnev2ACXWKxhtoZPx7Zpc9R5iqyarNEC9TK4q8mwKr7otBsoAH1wXG9nDqnAyPUtbONA0ie7NZndGDRmptESbpZWuD0j4y5x6FC/P9cZZ4aTEEB5AyDIL4nigp+IswrDLwe2XHPMvBlNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RWBDJvgepQBYSlDJ8JuDMz70Jqc8UcrOPs8aynALC6c=;
 b=ymohraKrs8FP0W/C4llCaZ5DXkAYB4FzjDA6C/Yjr8Rlhqvp+dbZ/uF4qWTq1kNMDONFlKyGAcug/zJ4vsmiovLlTZXSavtRvsv+jHQkD+wYIY33cbjMGsUdqb66njhdqikVIsU3iXcpTTeVGHHaluECoQUh6rXIRLo8lw2m6kU7F+gaO9TXJzK1+Kx1ZBv5WP7bJkEqY2Ccp/tWBD/g84vHt/jegoqwvnY1V90DxshyHJaTQlKiU/lEOGa3B8ZjioWN8OdzJSJO8eHp2oKCcZNYRXAU9i8SALfCEGzYvaomzNfiZ9wWpC9JfI7jQqjvnaTDUOIsXRB0FM2PDFPt1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RWBDJvgepQBYSlDJ8JuDMz70Jqc8UcrOPs8aynALC6c=;
 b=n+7ItN9B9ZrD+oHv8Rl9d2tv29ZCgo9zIona0M2ZdPH47y2eOPl9322U+BHb3MtsgZvwzAfm5u3Vvps+fn5WCoxPrsHGHtbuzBQ0sLLt4j0c7URJghlSW8RW2f9A1ZlFmaI3Q6Wfq8zJw7pqHtoQE/JB0x7mnKOcQTJL+7eSnhnGVHP2+GHYmagsEXbQ410Gex/sPnhBZ1isRCiEWKAPFw3izcJOiYUoO+hDmWhBQwk8hAO6CS+/jnvTG7VSJLkZDuHJchdeBYpemVwAboDDePfW/IATa7/a0QGkNRnoUcoXNn4u9bbB4REYR+H0y5jFLIzPNxJ5wfU6PTeQsWuGCA==
Received: from AMBPR01MB11979.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:6f6::9) by GV1PR01MB8500.eurprd01.prod.exchangelabs.com
 (2603:10a6:150:23::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 02:10:28 +0000
Received: from AMBPR01MB11979.eurprd01.prod.exchangelabs.com
 ([fe80::32ad:fd3e:e613:3101]) by
 AMBPR01MB11979.eurprd01.prod.exchangelabs.com ([fe80::32ad:fd3e:e613:3101%4])
 with mapi id 15.21.0688.011; Sat, 5 Dec 2026 02:10:28 +0000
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
Thread-Index: AQHdhEMQxDk4ugQ5Y0a/PsgdfcxDV7dNh8mAgAAK6c4=
Date: Sat, 5 Dec 2026 02:10:28 +0000
Message-ID:
 <AMBPR01MB11979D2E8EF73BFFEFF765CA1E5492@AMBPR01MB11979.eurprd01.prod.exchangelabs.com>
References:
 <AMBPR01MB119790E74A4DD3605C1479FD8E54A2@AMBPR01MB11979.eurprd01.prod.exchangelabs.com>
 <axNOCs88_0jzptTL@linux.dev>
In-Reply-To: <axNOCs88_0jzptTL@linux.dev>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AMBPR01MB11979:EE_|GV1PR01MB8500:EE_
x-ms-office365-filtering-correlation-id: 413387de-acb8-4f6d-ffe8-08df5274eed9
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|25010399006|24021099003|8062599012|8060799015|19110799012|31061999003|15080799012|12121999013|15030799006|41001999006|40105399003|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?Z3VVygvpDVElgxgycjtMLE5+PV4g/xaNwnqtUR69Gz4nw87v1rtY21Ar5N?=
 =?iso-8859-1?Q?v/hIsB/Euhv1Jevg47fmLgbD2U9aU8ja5KvKXM823eBuYVQHvvTn/MD0BV?=
 =?iso-8859-1?Q?t2GoWEb0xvuXdKbBOrCNYaAry2V5nNwcqab/MxH8zabrrOCoeaNMiWxdKP?=
 =?iso-8859-1?Q?Apd7i5KUqMiD+1UgkOQwRXOcH9d40RdkPg/izQoMjDow4yv6TkI3dQ+JV8?=
 =?iso-8859-1?Q?2Ylh5wPSuCds8itOFyvw8zQhzG/xK0uGH9AOcer+yXviPAqs0bTk0rmscS?=
 =?iso-8859-1?Q?xdmI4ePrB9VIO/QrXbSzugOWkehf7882PiZdAd6ZU+9H5amndSPlYb162v?=
 =?iso-8859-1?Q?oMalt5QyTfZx70ZvSeKVzMTVic/ciTRJGzDcHQtob5iSLWyFzY+Rmtd1e+?=
 =?iso-8859-1?Q?wqyYUJGTmxcGX1DIjoyVU5OtE7H/Th3i3C+Yn+VezjU9L1RiZ9g1gnPc1J?=
 =?iso-8859-1?Q?fgb//pe3IaTxe5NntQsZerC2Xbm9/+YVPhtZR7vyVn7mAIolAvGL2uOxBK?=
 =?iso-8859-1?Q?6XI6vIeQA5+IvhZEtWyUXI6r0EIsoYTAlY2GyVg0g5ISxt2vNDCZHGOOpj?=
 =?iso-8859-1?Q?/7MnrfjUA1HPtVw1ryfQerxGGCII6TdQa2bXQx29lTTvaIs/cxJhq1S7oB?=
 =?iso-8859-1?Q?WWIde7ILQlDvB/ChwOa4ULAWTIOHyHQReoqQz7aaG33wFQkjeKxMt4s/C6?=
 =?iso-8859-1?Q?smU4yDslELlKN2gFszWuzf3Tcd8kmh5+mERASyT67iO5TY7hl7dkXGj9gQ?=
 =?iso-8859-1?Q?CuHzPjBNrHV9VrBSrd833kt5cGXO6LRKWinCVQ8TjTrmTspgYY/bAxYR+J?=
 =?iso-8859-1?Q?nGYyhWFHF2uZ5ODK7Kr4JCYfRAawEUqL2wZ7LV+p5TmpbX+9TBOJ7ZRva/?=
 =?iso-8859-1?Q?2eIDWufPFIDC+0LcJaBd5u7YN41gC+4H+NZhMJ1W+Bl5qcplgy1DKbZlbH?=
 =?iso-8859-1?Q?A6e2JFfnqRxfp9CTOqmqY7DAcK/ZmBiTAvZHfmKXgiAQNIxjt/jiT1ATTb?=
 =?iso-8859-1?Q?G/k/OiBG7JuLcJVfhKoR3WEITmdpmtc1Mf4ovXfNuHvUiCTLHbtVxdva40?=
 =?iso-8859-1?Q?Lg=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?+aX/dn1fa6VZWRAZesbYzI4T/7esufV47AAfe5jZetA5LjL9gBnOAJqLey?=
 =?iso-8859-1?Q?3zlgxibtUFLPf45bQIVYqcklTzLlpvkjauCXoNebCGXARhcSJBl1gYuuag?=
 =?iso-8859-1?Q?tve1p4nWf6WhxglaffrvmIqdK2L4D8zf4fNf7LQ4pxDz6RA3U/q8Blxjpg?=
 =?iso-8859-1?Q?L4exCfGpgacEUSCvcy/3cytq1UqAsPBjiN3kymtCLItRyWxC2fV+X5Mzo2?=
 =?iso-8859-1?Q?b56u1GUQz6HNQnrCKgkxp1f6kcLvzT/it4L4p/wFtbSCULiJIgRYmidGp/?=
 =?iso-8859-1?Q?pZk8zyPJQJVgbeoK4d4W3PU7mtB47+lkf53iZjnru+DAoMaHXKil5NTpg2?=
 =?iso-8859-1?Q?OoyXd7BMCEm5p5a9nnJBCdLn6VOtxFzvPXJWwFJTOp5dcEVPNmqMkSD4WT?=
 =?iso-8859-1?Q?Br+AA29DxxMg8sK4QhqhUIAEvuxo3kxlUa19NXe79cXnX78TmX4UW1RqA0?=
 =?iso-8859-1?Q?OL+HW7nWrTiEPEKJf4g9xyyimQVnKeGxYL7cQn1OMeJVl5bzKQueUSMj2a?=
 =?iso-8859-1?Q?s2Ff6EVKjUiJev1eTDmJY96VzaeD0rXBb9NehSEiNmJWBVmK4jDjkUvgNv?=
 =?iso-8859-1?Q?9MoB4dGRo8HvwyQf7yl9UpVGB4ZGNoyIUiIPyjHqmv3EgadIUqIUCmQFxI?=
 =?iso-8859-1?Q?qQk9Vw6ZsdVJ5ijkeghFuCljeaYvfpl7+t1SN7Nar8ra5oUZooYSoo2uDn?=
 =?iso-8859-1?Q?bkpCKvVfOK6q9ScUIGLUMxlCDODkXM3CaaXwxSvY8REV7qaoIE8ZAYt+Ou?=
 =?iso-8859-1?Q?Wz0TyTLF2t4/h/UMyM+Uwfenm5ZHVYRqa+eybO42kCyCorjuv1g4bLwMwS?=
 =?iso-8859-1?Q?RT5OTokyuyv+x+JviDZMPNPvqZS1AtuvSlX7HQwDT34yIXFUGMQtDQkgN9?=
 =?iso-8859-1?Q?H4odrAM3TkvV65UtL9XoM2eUxV098EevPYMiRwN8x5qlKW5n9YX2ZWASGn?=
 =?iso-8859-1?Q?M7MkJq3ZduselyxMPdXkIM+OkdsdZYHMtAFOP7ibrtQNN9IenXiRKSRdjO?=
 =?iso-8859-1?Q?osKmBXFlStiZC/WoVkI4PTgkkPXB3HLI4zUNftwToNRZcZjPYc7WkBqDV/?=
 =?iso-8859-1?Q?rdlj9l7asU8BDk6Vz2F0WLUxIsBIrdZ4dzz+dD4wSJGqsDoOLVbZNuh1l+?=
 =?iso-8859-1?Q?Jcu7Zg7+XP9S7B/L9L/OopZ5uAxePe0snNYv9+/DMmEFLfYF7dNY+hG4S4?=
 =?iso-8859-1?Q?QeRK5wIR/srmTAST9R4qlby14sqmQF4mVPmMr/l3EJax9E1ESI17nFxQv9?=
 =?iso-8859-1?Q?ICvb7tSifBsBMgjJ/m82jpUyPgA2LoUep2DPhJrPvQgFWEIjBz2oyOTwuq?=
 =?iso-8859-1?Q?rDUdmUxigyInKPDN4aO2WMO/lU2oKgs5Zux5Z/GeIQVaqW0zJbeMtAkGkc?=
 =?iso-8859-1?Q?2OW+cBwSsiX7XfwYSxsUfJa3VhaEiOAmaIfMkTJPCl6mBppSUEzfHraVlj?=
 =?iso-8859-1?Q?brFzfcMQwBuyJMzvWG+WnmPos+0PJkkv4c/qhhPOtdJMEEV0OeGuy/2BFQ?=
 =?iso-8859-1?Q?/KCAFTywVsNgdITJZlU9kX?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 413387de-acb8-4f6d-ffe8-08df5274eed9
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 02:10:28.5830
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR01MB8500

Hi Shakeel,=0A=
=0A=
I ran TLA+ models of patch 11 ("cgroup: don't hold cgroup_mutex for=0A=
cgroup.kill") exhaustively with warpspec. No violations were found on=0A=
the patch as posted, and disabling each added safeguard individually=0A=
reproduces the bug it is meant to prevent.=0A=
=0A=
What was checked (LLM-drafted):=0A=
=0A=
Two models:=0A=
- domain: root/A/B with sibling root/C, modeling processes and rmdir=0A=
- threaded: root/A/B/C with sibling root/D, modeling individual threads=0A=
  and switches to threaded=0A=
=0A=
Each run explores all interleavings of kills, forks (including=0A=
CLONE_THREAD and CLONE_INTO_CGROUP), and migrations, bounded to 1-3=0A=
forks and 1-2 migrations. Below, "host" means a writer in the initial=0A=
pid ns, and "in-ns" means a writer inside the child pid ns (same ns as=0A=
the pid ns init).=0A=
=0A=
Properties checked in every run:=0A=
 - every process in the tree at kill start, and every child it forks,=0A=
   gets SIGKILL=0A=
 - a pid ns init is killed only by a writer outside its pid ns=0A=
 - no process with threads outside the tree is killed=0A=
 - nr_killing / nr_subtree_kills return to 0 after all writers finish=0A=
=0A=
Patch as posted:=0A=
=0A=
  scenario                                           states  fork/mig=0A=
  -------------------------------------------------  ------  --------=0A=
  domain:   1 host kill on A                            24M    2/2=0A=
  domain:   1 in-ns kill on A                           13M    2/2=0A=
  domain:   host kills on A & B, pid ns init in B     3.14G    2/2=0A=
  domain:   in-ns kills on A & B                      1.20G    2/2=0A=
  domain:   host kill on B + in-ns kill on A          2.67G    2/2=0A=
  domain:   2 overlapping host kills on A             9.18G    2/2=0A=
  domain:   host kills on A & C, tasks moving         9.22G    3/2=0A=
  threaded: switches to threaded vs kill below          33M    1/2=0A=
  threaded: kill on thread root B vs switch of A        49M    1/2=0A=
  threaded: host kill on A, init threads in B          927M    2/2=0A=
  threaded: in-ns kill on A, init threads in B         998M    2/2=0A=
  threaded: host kill on A + in-ns kill on B           464M    1/1=0A=
=0A=
  All pass.=0A=
=0A=
Each mechanism was disabled on the same scenario as a passing run=0A=
above (the migration kill and the CLONE_INTO_CGROUP check on "1 host=0A=
kill on A", the EBUSY checks on "kill on thread root B vs switch of=0A=
A", and the post_fork force on "host kill on A, init threads in B");=0A=
in each case the model finds the bug it prevents.=0A=
=0A=
Limitations / not modeled:=0A=
- Locked sections are atomic steps, and unlocked reads such as=0A=
  cgroup_is_populated() are treated as consistent snapshots.=0A=
- The task walk is assumed to return every task that stays in its=0A=
  cgroup (checked separately for patch 01).=0A=
- Not modeled: CLONE_NEWPID children, controller-driven css_set=0A=
  changes, the extra threaded css_sets visited by=0A=
  CSS_TASK_ITER_THREADED, lock ordering, refcount lifetimes, and=0A=
  memory ordering (covered by lockdep / KCSAN rather than the model).=0A=
=0A=
Overall, patch 11's concurrency logic looks solid; the two races=0A=
between pass 1 and pass 2 of patch 12 (cgroup_update_frozen() skipped=0A=
for populated cgroups in pass 1) were the only issues found in the=0A=
series.=0A=
=0A=
Thanks,=0A=
Espen=0A=
________________________________________=0A=
From: Shakeel Butt <shakeel.butt@linux.dev>=0A=
Sent: Saturday, December 5, 2026 12:35 AM=0A=
To: Espen Tveit=0A=
Cc: Tejun Heo; Andrew Morton; Johannes Weiner; Michal Koutny; Michal Hocko;=
 Roman Gushchin; Christian Brauner; Oleg Nesterov; Sebastian Andrzej Siewio=
r; Suren Baghdasaryan; T.J. Mercier; Usama Arif; Meta kernel team; cgroups@=
vger.kernel.org; linux-mm@kvack.org; linux-kernel@vger.kernel.org=0A=
Subject: Re: [PATCH v3 12/12] cgroup/freezer: don't hold cgroup_mutex for c=
group.freeze=0A=
=0A=
Hi Espen,=0A=
=0A=
On Fri, Dec 04, 2026 at 11:16:50PM +0000, Espen Tveit wrote:=0A=
> Hi Shakeel,=0A=
>=0A=
> While experimenting with a TLA+ solver (warpspec) against patch 12, I=0A=
> found two races between pass 1 and pass 2. Details follow (LLM-drafted,=
=0A=
> cross-checked against the patch code):=0A=
=0A=
Thanks for the report, I will take a look. Can you also run your TLA+ solve=
r=0A=
against patch 11 ("cgroup/freezer: don't hold cgroup_mutex for cgroup.freez=
e")?=0A=
