Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797281764;
	b=cR2ql7JPGuJG80KSDQsDP1zYkkxkDdvuqIgAE21i60hBMU0wmfw1PdOqQSXQg54YyWl6
	 vDJjjUl5FqmNagVI49kKJS4ppzmxprAVa2763vxBs+RrLL1/6+G+gJPXZAKjdO+MojAvr
	 Pp0bwyl6KYUuhVWrhmkD/GSZzjTY+yRFUvBcKz/z6Ax7BKasNJzjVKGWwW7v86w+YbD68
	 d5tN850UKu9kSvJe48BHwu/Jdn5Xs/Ogwik9skhPRKBJLF1VgtlQEnEWOE+v04SjiosCI
	 loyt/RQniJY2Xsi5uO4TerKwf9siDPzNfgOsCbuUV+F8EJFJtJXV9hPuwKXKBCvEuug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281764;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=RtSk9ZOtojwd2W9MheuRjAgI11oGz23Ojy5SL2ucqvc=;
	b=j8n4r9lUCCNYevbsxBuXRNLfK4VvQBG8NlHydPq3UTckeIJYIcVDXm51vB5hhwNB5H40
	 Ol6T4Y1NueyW0tOMRd9o200NjYYMOVGSjCFaecbBtrU9j/6fCVAx7YsFPBvtZ72Exr29S
	 tHmWIYjoEztRyKPcjB3i5YaTz0mdfG7p3tppWUr4kocjWmX1CkUVN+B+GNtel0xKodfKs
	 FtnHFG+Lo1n8iiq9ZyulnJjXSv1YTQPtjDTgTZjOG43PkWB/J2Pcmxy/84KOYg2moYFCJ
	 2XX9ZIzNJxBzfiwU8bZn9ieJRKgJSKaKkUGnmrVeXqMag5xX1KjbvQpiper5YgTmNMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=BZ7iM0QB;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=opSwNTyN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE15606A33B
	for <cgroups@vger.kernel.org>; Mon, 14 Dec 2026 20:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE15606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=BZ7iM0QB;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=opSwNTyN
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEEtbaB1618103;
	Mon, 14 Dec 2026 20:53:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=RtSk9ZOtojwd2W9MheuRjAgI11oGz23Ojy5SL2ucqvc=; b=
	BZ7iM0QBpMVLV5llfR4V89B9CgGbyaJMm86Yw3l2xhSGDEm0uDt5RcdLQW+n3nnR
	pmAylCUGemGwZzX95P4MIDaoB+0RG1wqS+14ieVNmUtp2wnNEIvG8y4biiyh8haN
	3Mym9/t4PB/I3NbT9FghXeF4dGWSF18IkxlGTF2NaVRgYWO4yZktDKo32aL8rWJG
	hPoOWSExU9YeI4CaW0ysA8qh7saiMIDrDZnoYayJZr6auegsk9i61QXs/9JiVDiq
	zIYBVi4Sw6JysBaltL2iAUESUAFpcEowLYgqyc6oe2enznOEDVoueP7wjgZCqo3v
	5ATZ7TLXu72p4HlhTr07Vw==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgygb2dmn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 20:53:23 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEJIvkq3005359;
	Mon, 14 Dec 2026 20:53:22 GMT
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010009.outbound.protection.outlook.com [52.101.56.9])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jjpf2jufw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 14 Dec 2026 20:53:22 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XDJzFbF485zH8rC6N6uWemg6/rSCAK+vL0zrpsNX5BYdf23nTACytEXolUkw6Ygbq3mj907HVdPNqvv/sE23Kysd/AEmQDQyOJ+G1hfFHvg9fRXRdEj+p9FqGgw2xP1ig5ZObl0X4aR1M9aniUK04utb33KKpRTEwhzKUGjwh8DALyuLRYmYTrXaBOw5i5wbROBTL+7zELg2kGnNH4hLAuE81d0NPacANq5Kh1PIhztKKC5hdAo44qspKoP4xmu67eT1HlhHXfOOeyHX9DgFWQEBv5UUvT0R5hhkzfsT9RjZyFxUSka4rrJ6QlvBYDxllXV1CUqjPbCBFwakldW6EQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RtSk9ZOtojwd2W9MheuRjAgI11oGz23Ojy5SL2ucqvc=;
 b=Cr5VJp5MdSAr1PZSytubq1QPAfUyeYvjrKnG0KQjcdcgk0s5P3rFVG8SsC1gyANjkNX+1tJhLuwXDbNVqZxTAQG4XWOwXsbIzq+fEKZ/otTU6vcJSfVmI2NyVAtWeraqbueSNV7rLuCaqZlyO4DuRZXyXK0x3KVM68dPJZFbP0/IBaXYndd4OekqWJU0yHje6f/VjdtqHmLCbBhsCA6aZG68fmODWBCOdqp4VofVNqPaUd2JJK+XTYuM/wSeEdMqTYEBgl1dF5XtzXj1bn25wiW27AG5TEWQBnq2U2CElkUZWBBTWBCWFf5UXwfn7eNr90LA9pZyMGY+xO8xkYc0xw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RtSk9ZOtojwd2W9MheuRjAgI11oGz23Ojy5SL2ucqvc=;
 b=opSwNTyNPxJcbww5C3WnHgBF7fmcAq7M2oVX+2UP/4vyS/BNVnHTCIW2IJDfTBYiUaVD4Lm07QeWvr7nAOh0QySYOoOnCImJ6N454cKWVYVlfwpileZHBWcp0Xes2NJnDH9bITw8iYjYIgsShr5QMeQ60fYx0EtOkMvjoJWf3Gk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from IA4PR10MB8469.namprd10.prod.outlook.com (2603:10b6:208:561::8)
 by DM6PR10MB4234.namprd10.prod.outlook.com (2603:10b6:5:21f::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 20:53:15 +0000
Received: from IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d]) by IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d%5]) with mapi id 15.21.0688.011; Mon, 14 Dec 2026
 20:53:15 +0000
From: gregory.herrero@oracle.com
To: cgroups@vger.kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, longman@redhat.com,
        ridong.chen@linux.dev, peterz@infradead.org
Subject: [PATCH 2/2] cgroup/cpuset: Serialize partition reset against writers
Date: Mon, 14 Dec 2026 21:53:02 +0100
Message-ID: <20261214205302.12083-3-gregory.herrero@oracle.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214205302.12083-1-gregory.herrero@oracle.com>
References: <20261214205302.12083-1-gregory.herrero@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0339.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ea::13) To IA4PR10MB8469.namprd10.prod.outlook.com
 (2603:10b6:208:561::8)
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
X-MS-TrafficTypeDiagnostic: IA4PR10MB8469:EE_|DM6PR10MB4234:EE_
X-MS-Office365-Filtering-Correlation-Id: 32e39dc8-91fe-4ac7-70a4-08df5a244647
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|10067099003|261028144727099003|261026121527099003|261021121427099003|261026140227099003|261102123227099003|261021123027099003|261022105027099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	4lVyNfTrrNBoWqCvo2tkZB1FoGS/T4RwdE5FY3spF1IoQqYxsBAOgiKFVshrR5JxHGITDQqPexNHKZlwfmP1vZew9b0fKndn9nD6q9ojRw9W3iCBAvz6fbJaUG6/7T2hdialiqYVQLhAGaGgYghn5fXFZ+b1/ZE6vi1IdqeQy7eEOF96X6xbMTV+zvz7TBCq4fYuhlklsz6830sDOSwxyMjNOfEjWgnjvdvNl2S8QalDVvlFmof9u+TTppBihscyiocIVtd7Zhxt4qFch981xOk92wtfWmPGXpENLMwEyhXEz3dTFjci9tU1zqAZCI/Lcuk+9r1J8JTB2iOiSQVrAJW+BA5+e0mnvBkSIXskjX70OgFzlpjoUj6D9QtT1ONQkThkvKtyZg4SOPi3ewvKDxGB5XtQgYtEthOdiQvVsg3xOGeRhMfX5LwDfiW2j3cY6r8wb80+AfmamuRrG2myyhLYw+nAPrWFHqWBy0TufUm2EHCD1+lvKJtgWkXG6Br+8iTOWNQBUAMt7DySFKo1r9Tm+1xPSF7fAXy950eLSiasC1LbUWQKYQUtiSAN/clYNlCV7ZqVqfr5kr6fjYXOSLpdvTyvC/MsuZkZOAv1f2rM1BSNB7eLBm13QC19EReYjV2l9kaiITVBNTZbdChQjCK15tcMmqOxTJMpTV1TDZY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR10MB8469.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261021121427099003)(261026140227099003)(261102123227099003)(261021123027099003)(261022105027099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?UragwPFZYPxGWmpGaiiPxaunneyso4woBgZpKmombZjVteH1P731sW/xc1Ep?=
 =?us-ascii?Q?uO9fagAWCx7noR+TfrkDDyDHk62/kOSdJ4Ud7FMoqtPZNfe8D6KGTIkUGHjt?=
 =?us-ascii?Q?JhiITfImYH4z6Lasy+piYGFDwQH0iAEtMq1uyZU/oWrda427uytVb5xYft57?=
 =?us-ascii?Q?lUjUalYqJq0elk+DHxTIEyoMIO7fZe6dyjfe/UxemMR1y/mTBB7onuHJslE9?=
 =?us-ascii?Q?uNW93U23DO1GoDUVWoKHnKELwpb6Mh2/KbNjqMWSAr03S1hPZxDOE9dpoIwB?=
 =?us-ascii?Q?SPrcfsUUaYpdoD1lek+KkgGm2aLDxxIv84JjWRGiLz18rWjG+5Tb7Q0sC1uL?=
 =?us-ascii?Q?eysw3JkKZ9iRrM17513oU3Xw+ZZumPJGV3SAIkv2d8MV8FWHItnM4ZSK0so7?=
 =?us-ascii?Q?h4zt6DmuCvH26ULoB75w+01mRdV2GCgYh6kdVj0yIzlDFAWV6ZQ+4kyQrWP8?=
 =?us-ascii?Q?QEhOm5aEMIfVpb8CU22xmDvPIKKZsl4usNzhCqPzmWp01ZH/9Jyas1ngbD7K?=
 =?us-ascii?Q?DTIIPEg8i1NFbR4IkuTnrQCff9JBy0cRiMJ1qdbert9GOKGjvcgzxlG7If2t?=
 =?us-ascii?Q?zwQYsI4VLdluS21aFpGml6DFAyF0mLdPIRXGYhGDQPDWcX3Rd0PxezaSk8rT?=
 =?us-ascii?Q?MaGRIEfTwwucKc2nRADxTtWQD40kgflN0lc7hqGDlHUhfOeVhmTKsJ33gfBe?=
 =?us-ascii?Q?kEXqHQ8PJL3OfHSCoJVhxVQjjy+7rs0ibqFF/q8HOruUwr7PIM5vq1y67j83?=
 =?us-ascii?Q?T3Yc/PV7TrW9EGKAjltLn6L7oxYpCF9SndX/Z1sqN0/OD+IUXKK01TOyznn5?=
 =?us-ascii?Q?7gQkiuNCiWNsex9PH0OZwS6NCYDgEThSnBc0qdwuv9/TFFARPi85RUi3eLcU?=
 =?us-ascii?Q?uAQiNVxs2CxVY7vJ7CTXdW68LVce/dZvqJJ9TkhsvKGqTY4KrNWn266Pkpos?=
 =?us-ascii?Q?tOLVU/SQ1Zkonnx8YFRQP4mTzjavBmra9e9wHnxXvr8ORl2ixJdkK3hsFXL3?=
 =?us-ascii?Q?hOwWknvM5z3030vCcmiaUU4HOjqWBtawiSZ+oYhOyL1M7ORlg3bUim+LSnbx?=
 =?us-ascii?Q?4PYZhinSBSQziXsTpF706wptvmiZf+z7wHGx3jQZwqRMsay7RuvDAgKy0QbV?=
 =?us-ascii?Q?dhdokwnoM5V91iMSxDaKxUQxpAFkigO9xmTPzgFgdRQdrhErw8fplgtx+jnF?=
 =?us-ascii?Q?IamYBb0GghJCJeBPORXCFJLeH0L8OpNTNwrwpLRLiUC3ix1CF1XatllWyAXu?=
 =?us-ascii?Q?NlR1tRuoHerlj+rwbIOVCOGn3Q9tOaWjQ2hWyjoeWYFPpxH9FbLYbExpafLW?=
 =?us-ascii?Q?K+zNSbA2EERJKWfuieCjTWPlJG3mobNGmF9R5uy1U1JHCYQ+aEVPjhPYCNTx?=
 =?us-ascii?Q?xzAPhFHt2QixF7MHZdUDFpNFEHVjGRolfPiGv63zVQUonrCYgYrhzIHvkRkW?=
 =?us-ascii?Q?h7SK2dZF2J7VZWGcs5xthc0AYEkQwfA1Ssk/sIZZi2XX7AKcffxgyHrrDzWW?=
 =?us-ascii?Q?yayIPrYYsd7T7FQKZGKBzcpR37QofTKpHZonGkKgLxA5Qa3OnQV50yAaaRdC?=
 =?us-ascii?Q?tEkjAva9EPjLuyrdK3qsc2qmxxgCcV+Xj5PWUVvuGwVFkyw3R6TENQNgvE/D?=
 =?us-ascii?Q?Zgg1EC/wBFizlm7Wk4tf2fEZ1tV4fSBNrQOhK+7jMnZVXCQkmGzQWPjIj+wK?=
 =?us-ascii?Q?lHbLIUPRA3mUEsX3J9VefdIuAifPZMM8ggrD74uggKmNhrLOZG1A3qFuBXwC?=
 =?us-ascii?Q?oeijLa4BucILFe/kwZyVUeyp/VVJLOA=3D?=
X-Exchange-RoutingPolicyChecked:
	UfTUOJyAlbHXJb6O8bvJ2n58/BTtQwUePHr64Jech/zScGUO1hRIrXSwTv9GLCCUBCaE+7Q7V3B7JKZU3PzchHFO4RiSJ6iTllzAatDa7Y0ckdDt1LKmMfILCf08RqPo1CdQzbOgMf0ube+voTiYINWRT9A/RsuUeQd9xYXDKu/kHtpyI0OoPByDUEEzsjAaiFP3qwskPrBkZLRxK7hPkOH7KoevjPhdXVlPJAdJCpSy11CXC+cWv+GOBaS8u7ySr49bA2fA14nI3FXt7cd55UpH2Cp+893PB/WytCi1Xg/RK5YfBy39CmfHJr0yxzdkvo3duHzPDSSzdh8J332VSg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	/jx+FymYeiaFVIYr/b6WEm0dmBVUzXAZNZATv3d33/fGG37eiY8u3EuvP7SxIkRo+7e5nV99BK265z9xXRlsn9G+6zJLQQAvrdNzyYvpFw3dEIszXn+Th0V98BcdIkyVZgsaSd4h35dh+o8ZFxrYtPrwcR07XKico2KGDsYDYasH2urqqq+3OlcVAg0nTxuGoutxg6aR9pMQ2gzin0jwJtZguO7curRPVGLjTphlV+f9xZREPPQn3dzAaYICKf59fdlwPWztQKcKttKhw4Fbiu28Kuh4EEaWmxWNSntgeXn6XLQqaNZMFThEBg6RV/Haf6R6LZF1R0AxlhqHQydEW0WWevoU+LCZcCdZMgyZP4aO7MGTF2F96zSL7Crcttfu460/+iC3VO0T4TaTZ9k3uNZxfFBlz82RJt6uuLG4Q7+D+9j7llC1moadfdlxeD0g5CdUuczHn8L6vr1ssrM+mr92msTsde/e2+liFOnx++g2GII7WjBt/yT9Da6Tx6pao2OEbYG8yzY9X3FZWTxZkx604taj5SJIRh9l1loZiIWlV/tWF0raFHCxUgDlxQ6gF9dTUmc2/nMhJWQJKEbhNXQ9VFwOCUBeFGbn79Rny4w=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 32e39dc8-91fe-4ac7-70a4-08df5a244647
X-MS-Exchange-CrossTenant-AuthSource: IA4PR10MB8469.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:53:15.7185
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SfZ9fbmGQfC8AycjI8X5E+hTwZm1fPlIQIO4s5QSHnNLA9p/oeJCjDc5mYoCV8jmN8uZAurSvlWVzsLf4zDo3RNUNxNlUiNEKEHAsCL9YPw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB4234
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 malwarescore=0 lowpriorityscore=0 suspectscore=0 mlxlogscore=999 adultscore=0
 mlxscore=0 bulkscore=0 spamscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612140083
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MyBTYWx0ZWRfX7+OaKMzqi6Rz
 7np4S4v8glLY/6pjIKHHaLYY31Iz9naHhGjBSlnc8uk8aHWwVtbz3eMCfeOBH+bp2uapTUAy5lq
 7ctBLUd3p7lgFPFi4pOGxFaSgn7fqSx/3ByMQZfRyB1U/v7gWUYi03Su8UPX7XRys2IeEHkAR4Q
 85dAEZeZMaHbeUnqzFq2ROpXgEqNfKoumpnuqyzOsM+D2TjHO2dFu8w9uAFEKStY9IhY9jjy9gA
 elOXLdlJt8EIoP6X4jv8Uq7F5WuaYU5zB5thDgl4JWQm3ez0prg8kM92ODv+1Q1MDQhW48EsbZY
 ridvidssUzlrKMKRBqEMuYwYm4FBaBck08FxD6zfwEv7z3+6tdQUZD2urAfuZ7RpeyLZL+gNxOP
 SKTCxRSWmPTbT/rUesxpHM1SabcKQittNcmoIO3eV6+NPfF/GxOCG+k9MAa8YxAV69W7gyODPo1
 KZDXy+jGq6e1Fr6Ds56IDeOIYvEvC8l16rybhOw8=
X-Authority-Analysis: v=2.4 cv=d/5gWhjE c=1 sm=1 tr=0 ts=6b205743 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=RD47p0oAkeU5bO7t-o6f:22 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=vs6LDUg9AgGQhcG2BpgA:9 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:13529
X-Proofpoint-GUID: AGEg7xxOwpmb0bp2Dg_U9BeJ0v4TGE9h
X-Proofpoint-ORIG-GUID: AGEg7xxOwpmb0bp2Dg_U9BeJ0v4TGE9h
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MyBTYWx0ZWRfX7wd06TBcLHee
 pDJoiVa/qKEldKikN5omdyBbJQc2qYKQLIUalJ2DES24F2+KZJ+DH3j8VvWBgYofJw0i2UhE19+
 qUwzmCs9yL/hWZJ5BntZ++vk9nOUlvWsLggO/jw4GsixkupGMXc2

From: Gregory Herrero <gregory.herrero@oracle.com>

Commit a22b3d54de94 ("cgroup/cpuset: Fix race between newly created
partition and dying one") moved partition cleanup to css_killed().
cpuset_css_killed() resets the partition and releases cpuset_mutex
before cgroup core sets CSS_DYING.

A write to cpuset.cpus.partition can acquire the mutex in that window
and promote the dying cpuset back to a partition root. The offline
callback no longer resets the partition, so its CPUs can remain
reserved after rmdir() returns.

Set CSS_DYING after resetting the partition and before releasing
cpuset_mutex. Partition writers check is_cpuset_online() while holding
the same mutex, so they see the dying flag before changing the
partition.

OpenAI Codex assisted with the fix, changelog and race test.

Fixes: a22b3d54de94 ("cgroup/cpuset: Fix race between newly created partition and dying one")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Herrero <gregory.herrero@oracle.com>
---
 kernel/cgroup/cgroup.c | 4 +---
 kernel/cgroup/cpuset.c | 3 +++
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index e5f92b92362a..7e89c9825518 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -6285,9 +6285,7 @@ static void kill_css_sync(struct cgroup_subsys_state *css)
 	if (css->flags & CSS_DYING)
 		return;
 
-	/*
-	 * Call css_killed(), if defined, before setting the CSS_DYING flag
-	 */
+	/* A controller may set CSS_DYING under its own lock. */
 	if (css->ss->css_killed)
 		css->ss->css_killed(css);
 
diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 717514c46988..9afac7dea64a 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -3761,6 +3761,9 @@ static void cpuset_css_killed(struct cgroup_subsys_state *css)
 	/* Reset valid partition back to member */
 	if (is_partition_valid(cs))
 		update_prstate(cs, PRS_MEMBER);
+
+	/* Block partition writes before releasing cpuset_mutex. */
+	css->flags |= CSS_DYING;
 	cpuset_update_sd_hk_unlock();
 }
 
-- 
2.56.1

