Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797586225;
	b=xjqTMlP/80vIOTC6VywC9X72NWW2PzgdfXPUN4EcK+Zfs0B8utmFjvqDFPsvm3Olhmu7
	 d9L1kc9JqG16angpzpcBm7uGWcfcFuTJyI3ocTA1JoWGbt9lsdi53ebQtjrxL10/fVYTr
	 qJU/m+zfIQ2wjsuhCFbOqa97mnyDzCGb2XHbNgZ3MFPWLgO/BQJ5QAQ+TGSwKP22v8ufK
	 kR7pqGGFYWiK7f+Egg2cizGJwXGx231S0E2Vr9vs9Gr3itBxed31edIrJlf792enN3+9U
	 Ork1sMyDQ0nb/lsXupSik9inZ/AyhKzfpbMJrYOTCaS7KxLVcOIhd0VNUa0G6XPB5QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586225;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID;
	bh=tAeMF/vWAs0xnqckXfYL6SlrqKZGgmqFD32wkRnaBFA=;
	b=zRw9P4R5PjpJEkB0FDDnjMGJTTlhggZS2iO1vMgu8lD4Tq7FMWiLK/Athl7GrT69FLgS
	 3sXWP8Yp6SkSWhH7uaAf3cXwTYkqnUmrGHCNg+c/RG3POD7An7Sz5+3Y+XGNbXNtJM5SV
	 NZ3zh+YtTddOOp8dtzS3X+mkJ8Fdoq77PSz9uvZBQ/z+ZTM8NeNe6XiZv/nAB/8zyz5Uw
	 6zfvTE4jB7fc/iz3YsCvSFnN8ERgwrlzzFrHsfLGv0wqMkXXYLR9/FKu1hcnY0cDUsyUY
	 KQE+cOsSGYOujc1n2MpINSwzjSojClRmIuDhjDHpk9RBBt95Bl36GAgKP0lPGl2x4DQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=e70yXX8y;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=zx5FLMxn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6E1606A6A6
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 09:30:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F6E1606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=e70yXX8y;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=zx5FLMxn
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6UnJ93922356;
	Fri, 18 Dec 2026 09:30:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=corp-2026-11-19; bh=tAeMF/vWAs0xnqckXf
	YL6SlrqKZGgmqFD32wkRnaBFA=; b=e70yXX8y4tqYJ6R8+OnQxwUSP34jHkN7O4
	Reyq81RdDswyjA/3aWHTV1iPXYAMXlZKlO7fFnr0nY7NX5yQQMN7U6dQXy3XoivS
	1QXa07BZMIfknYaGv450UmS+QfkUGOjGAJCaQwNtnYEKGK6jiofIxyD8CzZPUzEP
	kgrLnePfWRKxvwErp0dxZsyqxiU1A6y1NwbvT5Cgejfy2NzWGAWNIKY/ih+M46N1
	1h6fePVGwWQcqMHu0pAEzttNPn3Zk6PJcVOjw8z9Nxtpw4SmReogvhpK33Zo0Reg
	c0jvz7mynehcX4HjyZa1FjmVNigpiO5J2Wtvw4U3rULUVgYSCuCQ==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyet9sm4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 09:30:06 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7O91k613226;
	Fri, 18 Dec 2026 09:30:05 GMT
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011058.outbound.protection.outlook.com [40.93.194.58])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jn011byaf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 09:30:05 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=igO4Re/YTxduXw1RvTM9U5snGsYv/HXxIxrw1QWY8kHq9BGdErLmIDz5jz3qZ7gZ8gGk9PXnOS23U32hqIjN1xXl20mXsC7sieGP6RSl7nVo6RcDkXIIX4Fr/S3q2YrT05o4rq1NAhevwKlfFwQEf2tW1w6PsIojXsn6KZsGLiHGP7ATRoKioBHTGk3r1xRyu9h4nFcRURPto03+qtqv4PS0WTXnnG03V8AiHk0tWadVk6PEEQZ43Jhd2GyjROsRZazeell0ca5pPgIuQwxLxQwXlSIQNMcKPlNhPfgkGi/P9x+T78sWAbUwSiBQo1jEtxoxqkyuQAq9h9udc/xe1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tAeMF/vWAs0xnqckXfYL6SlrqKZGgmqFD32wkRnaBFA=;
 b=L0wOCoW9uGd7LadRefw1djokHLWeLL6tMf+dR5+yJxlm6evBz+hEbzknro1SnIGgEMZ+nKeVmMUVuIuScdfLp1SSqhxLO0+2NIu228HQ499fBpwWCyGW2j/D9HvtRx2LVKj3mVTTiPCP+2dAfjtoX3NIt79JGdcTJd3dP7+Xfphn3VJlUXTx8SXwaXAqucYWCzLoZGq130NX+JJnCnIjzSy4xIcY3x5+N526SXrmIbBEKdgteA2fGYZroHKXkQzb5U1zRD6NitZSPJ2tENQqKtT6UBksIeq8YzViLySyTYL81b/5vg8BQO2Wf4xlcV2tsEX9+O3tJmitnqliWWzNoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tAeMF/vWAs0xnqckXfYL6SlrqKZGgmqFD32wkRnaBFA=;
 b=zx5FLMxneCxKNXgh1zFCcyjeTbp88VbQoIc5n4Q4b1A7rJogQaRwYG/mVAMvMGgKkV4UfUa7mJYHwRNDN5G0eyRvltZzO13cvpP3oko0h29WoihiasetRgbWFEuaIilSx4Czuurtmc0SfagB7OVIZLurp7Y7LUA9+sgupo0qpoI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from IA4PR10MB8469.namprd10.prod.outlook.com (2603:10b6:208:561::8)
 by PH7PR10MB6178.namprd10.prod.outlook.com (2603:10b6:510:1f2::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 09:30:02 +0000
Received: from IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d]) by IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 09:30:02 +0000
Date: Fri, 18 Dec 2026 10:30:00 +0100
From: Gregory Herrero <gregory.herrero@oracle.com>
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Waiman Long <longman@redhat.com>, cgroups@vger.kernel.org, tj@kernel.org,
        hannes@cmpxchg.org, mkoutny@suse.com, peterz@infradead.org
Subject: Re: [PATCH v2 2/2] cgroup/cpuset: Serialize partition reset against
 writers
Message-ID: <ayT9GLoE6SDaoWZX@gregorys-mbp-2.home>
References: <20261214205302.12083-1-gregory.herrero@oracle.com>
 <cover.1797322208.git.gregory.herrero@oracle.com>
 <0c7868472c0434928baa08f637a0819dad83498c.1797322208.git.gregory.herrero@oracle.com>
 <9f8d902c-cd9f-46f1-a376-71e161c771cf@redhat.com>
 <606b10b0-02d0-4e96-aae0-b35081d2927d@linux.dev>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <606b10b0-02d0-4e96-aae0-b35081d2927d@linux.dev>
X-ClientProxiedBy: LN2PEPF0002027E.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::55b) To IA4PR10MB8469.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA4PR10MB8469:EE_|PH7PR10MB6178:EE_
X-MS-Office365-Filtering-Correlation-Id: 02934157-dc43-4c3e-1a64-08df5ce97e38
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|4143699003|56012099006|10067099003|18002099003|22082099003|261028144727099003|261022105027099003|261009223027099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261026140227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	NXB0jeC5w7xfeY5Ulze3mzlOfw0xV9eoFNXxJzQh4iUvvXYJ3whaqhEJKyyGBo3pbYIIDKKjQKOtf0nVJ4NS0QYrV6Z5mUqgGQWuM3ZGkyvWWSJXA20QyThhNxz7YP0ZDTfpR8Mz+12qPKtUEW42shVg1091MUPAC10SELAj5cTIj2fCwTnr0juyi0EJSqEHs8H42c/esSNDUbK84eX1AgdkypaJm02rMHPlUAM2UPmwjkrU5Y5u8w7OYiimgKUIB/TnuklTRolGGVDEVSnAm5Qwg23SFPGB38Y8q5K2zDbqF3PWzk8fyNB2FhhHHHxonq3CgPIgoeTP5EbatYtMgC82+zhfie/zI087v+x6O4bKMEtkonmQvCLJ6Gonqpt2RAuKhd+Qo+4d7cLqKu8e/xEBMLt6agxUmRqoyEvv52KLVTZdacQUjmBGwC4BWIUfs5trPTY5kSTgq0zxTur+sgi5PQ6f1fnGyO69zaK4UYyF3au1S/q6lBBuYK0L3vKqqXHTD9Kbl2nPKFdW4uXwekYNOWdVlwVIii7OJa18HpPQxDJVGG0KiNsQqvX13uGEUglMa24+xH6/icPEDTu7PEPNysFfkrXw2GKgl5b8c+6SW56W1TdLKkSIYTMCF2Ch5iInUptCpVoC6+zQxgmIawQBr+mapS0NGq1V5EXMczs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR10MB8469.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(4143699003)(56012099006)(10067099003)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261009223027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026140227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?UobOtVRsxYPDyIAhYYYoRys1iUWoSuiK07x4ozjGa+Uz00VGqFwgYNXfv3vE?=
 =?us-ascii?Q?eRkuwEETaV7pHWi1gO4z+0WFx72FNfHcVduB3dVu+Z51/R984d6Xzh3HYcbR?=
 =?us-ascii?Q?N5SPyjFg/ysKVYur0G2DkqvKGf2FM/VGmirbcRws0bifVnQzk66A9w7TEhEI?=
 =?us-ascii?Q?AxeepN9nS59v6s+YF2k8BQgfdzWNzM2Ej3e6gjF2EkwLBKT+dgxjFzCsD4rL?=
 =?us-ascii?Q?hH7eNDKOLRDJ3MRm+6/SEEDSUbhy9K+yOdnks+XzuQ0krNyP1wN9lkEkNZVJ?=
 =?us-ascii?Q?iKsvesbfANYHa0lGFQK0FD7JwdYCb9eNQ0p/Zt3CyNwX1b6VDE/ETQihDdo3?=
 =?us-ascii?Q?QXmHfdcQPcoOTKS0pEm0yBvrp7n1t8/d0lnwogVIY5GLOaKs6VA7eMIISI7r?=
 =?us-ascii?Q?fMtfgzkCD6BFchycC8NKaVNEpRK4jeQ6yX7eOJflKNSzFdI5NLEJzPZdU09f?=
 =?us-ascii?Q?NYFG69bLn443IkIhyiHvA9i4xMMtygGORFiK9ZKn12t49B4/r2c9CP6isp7Q?=
 =?us-ascii?Q?E1Je8PeDtX4bDCszQOM6S4UlBHwUjhcbI13TIN4n7+zj1ucj+XglbpLPDJXg?=
 =?us-ascii?Q?mNNM+ooADSda8iziZ96/5+k8YK01d0jaG7LWhRC9t98YB9CyvPb5pPNLkbwp?=
 =?us-ascii?Q?w4Id4+aGRiHscWaLxCXz1KwO98dbdR/TD8S5m+VKpDivTI+ObyufPYAvKTpI?=
 =?us-ascii?Q?o1eheelgqGEO9vrAkjfG0patpILzSWFjRltLD9cflny6cqz6hxUI4WMD7pJo?=
 =?us-ascii?Q?bx8f6SKPFzls9FfxMiNLBbghbnqsjJtiBCcw0uJTQzRl6oKEAbSGCKMC8tCc?=
 =?us-ascii?Q?Ong3yNtajLLaNmbnmwZ6zP/+7SajpBOl1IvHp+uU3ELgHRJftTCPDVxYrJ2b?=
 =?us-ascii?Q?QPiis1YFG0pReV7uVdtLv6radg9FwGl1ngWSH1QtjUzbsk2rCH1B+gLeZCyB?=
 =?us-ascii?Q?w315zzj3C4gxVNJkXK19JrV3B4WCcuNEnpCDFXGDGsR6Ggs95EJFAyPPT6H1?=
 =?us-ascii?Q?pfBIz7V0NQxJJNmCOC6GRAfN0agNrNHeQ0TlhDVL5kCA1Q0Sn3F0Ha36eHhv?=
 =?us-ascii?Q?VoHHeBtoyrAbF9kcYtyO6LNTGt78v1Nua6EWfgqLgZyoC/6OL8y9Wn+zdXfE?=
 =?us-ascii?Q?cmQZ9YgjNyggF4eIinKag151bL8uAEREnK24oTNVxai+IguUg440lzjSDRHI?=
 =?us-ascii?Q?xIYD9wHlNVP5T8x96qs8xVELWYA+YwShUe0vv5IkSX9m+1ian0K2B8tKHf8b?=
 =?us-ascii?Q?m5v//Ei2WMizKLJj4dOTatgT44rQY8SCUvghucAnawvRjH4EeTyywwZk/Cez?=
 =?us-ascii?Q?L21u7EArR6xUlJmDEnCBrAOm6EPcGAJdaY6EXRE+dFhIP9GRHMXMJZ76U4rn?=
 =?us-ascii?Q?qqOG1IU3Zdg46YsCgu8S3hhkxsQL3hyQWlQYorEnxBne5bT6bYC3azou8iNA?=
 =?us-ascii?Q?38OUxBjaYEzJHPF6OBXOuGeS7FYqMhGi7/s8oEXylKREJvoeItPdmRj/7KGY?=
 =?us-ascii?Q?HAcLy6AnX46+mhzdOvQw4ebTTwKhWVxXRYWKcEaIac818ILnw5Ll0raz+ytp?=
 =?us-ascii?Q?F0hUPM8MwGuUcoGAY86qI43sXutJfK2OJgPR57PukJjYetgQqex4/rG7bCN4?=
 =?us-ascii?Q?Cgx+F+KkltN98zSalug395dJUur4m5neAzb/ct15vPH2q5XrLGw/nCbMEgX6?=
 =?us-ascii?Q?gViGXNUAbq36CCpo2gfGNPb0JlZsTpQ0PDYJplIecze/BdlgfeumDrzwm84u?=
 =?us-ascii?Q?qca3fgINPjXqT2s5vNSC2spgP4VoutU=3D?=
X-Exchange-RoutingPolicyChecked:
	UJjd2Jt4fhA++Yp/szNmc9XRFdlbG2PTxZqbiA8TP8kDBIJOlX8SHEi/Iy8uuIvmyvRHPAdLxFFou3nHnY7Fh68A33X25iIL882C1jy6qKs4J7oQjA2J96nGaYDtXJoZbVxFEoAI8LWt1kLcEP1smQ1F3OZiUwiUQYJpYaoSiWY4GqyJeyHXAhwKape26iHx7e8qFWLxlquy9rClECsq0AzQBE8mswEpxD5Z1M2Dq0GJddFTK7SDZiDrFR7p3IYhQNiL4eTgkWZ3xhY3ohOgDWUSpVFFdZ9CQe+ypuStNr+CA9GaSglynTzbJqb7I3/yMsVbJ4fVye/oB/X/pPrPgQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	TvZ6TVJkd8R10Xx44xBqUBd+LXewD+RyXX+JOCaeYBZo+Ki2AhZrKnimn+jwxV9+lKWgR4lquYPYATj/LIst/8FLHm/9Opv1cIegr5FJskipzu3FVLy5DnNzCP9/6hriWkzd3W1mYSruclvQnTMYEPqJpaYvpKsB9lexXPMk6fK/mFEZUDikkKzESN0pLJxNZYw+ZO5VLUzORnEFJ8j/WmQtJ94UcIZAeYiHq90YfgbsyCO4shTl7u7KK0magFEq1ghE4EDr5gXsvOSFvkcIwnDbiGiZxwdDhKBmyBqiAzWW3bCxfe0rPlKOf1oVilCNHNvyc5JaLr9QJP8bYW/Ahl95RkpB+faC2wypwAhwQYcP+raCXk97xyTcYBCz/9fQdtOFXpPJgjnaxQ+RahX96b8iKhNZZt+lT5uYJQNeAhdF8LWbtm7S8mdEWwfYXbrtXDttG2m3v/8hW6KkJySgztIdxdjHEhc2D9+yIxupa0t0HzFz9VORIBylxPtkHTp1ntfdMgAj6z0QlVygpRuO3lA2zS7w9BNGLQ0qizHL6+QRygc0M30TqU2Eb8PrC4hlndtFNk1HMqfXBruI/XWMh4JX+VZqBuURlxaggHiZm1w=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 02934157-dc43-4c3e-1a64-08df5ce97e38
X-MS-Exchange-CrossTenant-AuthSource: IA4PR10MB8469.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:30:02.7161
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8i8VFleicftSaM1VNbPm9MN1k2Yo7+ROvYQoEV4MS+7K5dw07kqDtiKuPAgrXMzLrElRt4duPonDJYYb78uycTKRSQVA9HWnCCcE7o+7Q8c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6178
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 phishscore=0
 mlxscore=0 malwarescore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612180037
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfXx3cFETaiih9F
 qGwxa475GToDxaGQq9ZQ1osB2gHFEKg0Sx0IZkZFhm/C/DK1/bD9CNyUOq8TkBSqjiX662cSvCk
 I44oR8QiTjuEA6CwE7x7U+ya0wXb1RDYillmiAG5bUHOlcHr8u+51NcizIySrZiHjzhj6iMqzwO
 a7NJN1E8mQvbmlyrWida/n38awOO9xA2eWHA1PgPzPN9ckTeoc6u2aZ32yMyWpuCoE0y4tWgZH2
 D4gjvUkG1OMqDKy1gkmilBV+qYuGonsRd95WnehyKozUT0+a+Zpo2E7z1VmscDssddTjC+r4zin
 cELFAGzz6xgun00VfplRaOfHuxlBrTYGUR4bs3PNHuwcAAYmHcSJchNLhy7OLkvzWOu/Oz7NZ1c
 lQBgHLpWJFD20vXiAYfJauKjO5Rsz/gnWNgEPbLRqH8Sidg4wHXoEozZJj2gR/nBp8eBo6qpM6a
 yI12utk5QgEodwub8yw==
X-Authority-Analysis: v=2.4 cv=LKLz05W9 c=1 sm=1 tr=0 ts=6b24fd1e cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=3I1J8UUJPc9JN9BFgKH3:22 a=yPCof4ZbAAAA:8
 a=VwQbUJbxAAAA:8 a=LL07UprI9-XWre4QEiYA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: vO3xc_QBYPl2DNu-wxHrUOYOyzPws4EK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfXyDakVLmd9/To
 koEBbyuPlN8KBmvUDdexh6qe5b9SvoO+dJ5L5vR7lDM7LCZbYWzZQh3oqOaAqeiwMoMkPhCSxA4
 YRwUyPHHpx9egXsj3R3DLlzSYHjCY07wltb+ABWqjZSu0xV31re+
X-Proofpoint-GUID: vO3xc_QBYPl2DNu-wxHrUOYOyzPws4EK

On Fri, Dec 18, 2026 at 11:02:19AM +0800, Ridong Chen wrote:
> On 12/18/2026 4:39 AM, Waiman Long wrote:
> > On 12/15/26 3:11 AM, gregory.herrero@oracle.com wrote:
> >> From: Gregory Herrero <gregory.herrero@oracle.com>
> >>
> >> Commit a22b3d54de94 ("cgroup/cpuset: Fix race between newly created
> >> partition and dying one") moved partition cleanup to css_killed().
> >> cpuset_css_killed() resets the partition and releases cpuset_mutex
> >> before cgroup core sets CSS_DYING.
> >>
> >> A write to cpuset.cpus.partition can acquire cpuset_mutex in that
> >> window and promote the dying cpuset back to a partition root. The
> >> offline callback no longer resets the partition, so its CPUs can
> >> remain reserved after rmdir() returns.
> >>
> >> Set a cpuset-private CS_DYING bit after the reset and before releasing
> >> cpuset_mutex. Writers check it under the same mutex through
> >> is_cpuset_online(). Recheck it under cpuset_mutex during hotplug, as
> >> the traversal can select a cpuset before teardown and acquire the
> >> mutex afterward.
> >>
> >> OpenAI Codex assisted with the patch, changelog and race test.
> >> Sashiko suggested tracking the dying state in cpuset's own flags.
> >>
> >> Fixes: a22b3d54de94 ("cgroup/cpuset: Fix race between newly created partition
> 
> >> and dying one")
> >> Cc: stable@vger.kernel.org
> >> Signed-off-by: Gregory Herrero <gregory.herrero@oracle.com>
> >> ---
> >>   kernel/cgroup/cpuset-internal.h | 3 ++-
> >>   kernel/cgroup/cpuset.c          | 5 +++++
> >>   2 files changed, 7 insertions(+), 1 deletion(-)
> >>
> >> diff --git a/kernel/cgroup/cpuset-internal.h b/kernel/cgroup/cpuset-internal.
> h
> >> index 1ba94ffaff9d..8e3f7b69897f 100644
> >> --- a/kernel/cgroup/cpuset-internal.h
> >> +++ b/kernel/cgroup/cpuset-internal.h
> >> @@ -47,6 +47,7 @@ typedef enum {
> >>       CS_SCHED_LOAD_BALANCE,
> >>       CS_SPREAD_PAGE,
> >>       CS_SPREAD_SLAB,
> >> +    CS_DYING,
> 
> The other bits here are features configured by the user, while
> CS_DYING is a state of the cpuset. I agree cpuset needs its own dying
> state, as CSS_DYING is only set after css_killed() returns, but it
> looks a bit odd among these bits.
> 
I see your point. We used to have CS_ONLINE in the same enum before
commit 4c70fb2624ab ("cpuset: remove redundant CS_ONLINE flag").

I thought reusing the existing flags field would be preferable to
adding another member to struct cpuset.

Would separating CS_DYING from the other flags with a blank line
and a comment indicating that it represents internal state make
sense to you?

Thanks,
Greg
