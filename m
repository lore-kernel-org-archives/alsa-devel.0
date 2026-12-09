Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 279BF606A31D
	for <alsa-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=f/h1MY5o;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=ADALogics2.onmicrosoft.com header.i=@ADALogics2.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-ADALogics2-onmicrosoft-com header.b=Jh6aQPd+
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 83D7460241;
	Wed,  9 Dec 2026 17:58:06 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 83D7460241
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796835496;
	bh=UuBILUe58VNPhz7aoYLrkwAQwoPzz3fFhQtFxz++7Xo=;
	h=From:To:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=f/h1MY5oDRY2XYTzGQfNBYCWmiGnX16TFOByP4FNUOfY5kZLVmBWiiHViQo8ejm6t
	 pT/A9ynM1+JfOnHkI0AKyRV8JvJkOr71XySmidj06q+BMtNG72kQWqhNSSW/hrAe+N
	 7XAyfmYFoBaDDajIv0zeWI3LE1bGHcvx5mjc1OcI=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C16E8F80716; Wed,  9 Dec 2026 17:56:12 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2B942F806DA;
	Wed,  9 Dec 2026 17:56:12 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DD7E4F80518; Wed,  9 Dec 2026 11:33:10 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.80
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1796812389;
	b=ABtrqS7jV9f1Xtyd/uWAJhPTi7hkLw/Erh/mexiJgyosSX5JlpTB4zDxAPKRbLKFTf0D
	 nAyN4Sp6AjqTsumYp0OruXhAI8nh5mtZbYeOfD6WEEnT8ZKq0jtw+HKG820yLym8Frur5
	 GepH2ba29HLxGJWG4RBQoGSdOeV/XZuRE+yZTMceLWTtVXDX3AndOhdCHDZ81ZNWKhtVq
	 FmE/lXRFZMXD8k3WeiSWkyykvmHS1zkpBLwyTArZTYKf6CG88UqaifKtVyC7wTuTLVIYq
	 3MNPwwxgyyWvRemp8u93bmpQivaMwxXmGIRGWbmPY6UIbDR0Wj2Os+tQtYq2xypaEsw==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796812389;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=IZelDgwYrbEPeTz/NmTwoeUP+uPw+xHLvqawZso6BSs=;
	b=m9v8SK+xtrggX52Y4pfYhb4y3kHNjRul+hZl6Odlx2aTcx5Lwos25ag/j8a1KP0z+27M
	 aKvlJIF1wkcVIBhJvRkTh8AIM/ZpZ+IdVfgW+vn36P/ou1HuhHLgBTkXSOH251QyPa7Hc
	 RDrwI94RqV5HwRI9zNewKj0mUVZjzCCieVDB8S3VskNf24nlWn4YOHpNgSHNJhcqdNz5K
	 KCxEPUVC+acCjp++44wnC5355Y23axpj+0lqG5MDOxvP6MGEdA+dEj6lNqMxBoryMm0CW
	 4N4drWU+ngkcNMvId2rFiCwQ10LUG8RaCh6gLS2JJW8SPAH7Fpt0XhYwwHvFF0OoBAg==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=ADALogics2.onmicrosoft.com
 header.i=@ADALogics2.onmicrosoft.com header.a=rsa-sha256
 header.s=selector2-ADALogics2-onmicrosoft-com header.b=Jh6aQPd+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.80
Received: from LO2P265CU024.outbound.protection.outlook.com
 (mail-uksouthazon11021080.outbound.protection.outlook.com [52.101.95.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 8F930F80088
	for <alsa-devel@alsa-project.org>; Wed,  9 Dec 2026 11:33:08 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 8F930F80088
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=ADALogics2.onmicrosoft.com header.i=@ADALogics2.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector2-ADALogics2-onmicrosoft-com
 header.b=Jh6aQPd+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T7npmqgYdCcm/8p9PB8quUckejLJ8oZ2SqoN/wj5Xy3XcmXuMb4EBBPv/Wfs3dmJ0kjxM9gy3M5S4KU5wBkM7Ob/2Ny0xL+XymlciCfvl8+XtmxrmroARbp3/3czTd5/++bErOqQFkMvcdb6icyqOuixL68pXll//gVLAPUK0zTkl95djQbv2euueiGOIYn76VFiRBxPkrVCiHyF2Ok+YFjgnJqP+Ex/zo14kFlVDfaVWa4W/9dP0IUAVK3sMbMnZ4W4cRDElkrnpDIbOo8JBNd4va1svs5QHAJfvs+e366TuRZkfB8qhHdIn/BT1WIt3L8RRhQOLh66X/TVQmYy2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=IZelDgwYrbEPeTz/NmTwoeUP+uPw+xHLvqawZso6BSs=;
 b=d7eIvT9mtspegAtuSqXSHrzNxSenaZ728yFZ0D1nJ4GmWJKXWYSJf1zedVErFCmfqeZkYYS0souDCxyP7CvcrAKUvSn11guf8Gd3mA67wuP7bNm1oeB1YO7Dv0kZQh+xGQw0oR4mtC9dAFnL0e7M6eCvGj35vz+Ig+oOqHXq7y1XIaOIS+Y0mY1qRdZQSTwv2RLCyTnVCgnBpUD8TepnTEkkRB7zL8kgex8ZvjpbW0zqmXHi6PgZYRBpIc+VW3P2eV7QT/3i4a5A+f51EAEeUFiE6UcQFz7VRSrLEmAwwbcA/4rMsn0j9F5zw1fN/4VbYLBdSVkZ4F//yOmRyRqA1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=adalogics.com; dmarc=pass action=none
 header.from=adalogics.com; dkim=pass header.d=adalogics.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ADALogics2.onmicrosoft.com; s=selector2-ADALogics2-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IZelDgwYrbEPeTz/NmTwoeUP+uPw+xHLvqawZso6BSs=;
 b=Jh6aQPd+9b76u40t7VakbhNIdVT8uhlYE+qL/S9d3uSe3llgr8w5CMKfPNNL0BC/citPJhp3ksX5irVf+TKcDaqtQUbCsAKMRhv+VANGmLbs/v5EGi9XamKY36iDprguZ2YgHe4EC7zlE/iu3zl6Pd6A05RpV90A5dLkWZkWY9I=
Received: from LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:da::18)
 by LO0P123MB4300.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:16b::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 10:33:05 +0000
Received: from LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM
 ([fe80::4fc6:6155:6a5b:ab31]) by LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM
 ([fe80::4fc6:6155:6a5b:ab31%6]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 10:33:02 +0000
From: Stephan Lipp <Stephan@Adalogics.com>
To: "alsa-devel@alsa-project.org" <alsa-devel@alsa-project.org>
Subject: Private channel for reporting a security issue in ALSA?
Thread-Topic: Private channel for reporting a security issue in ALSA?
Thread-Index: AQHdh8iV10P0GRWnMEKSB0XtU49SxQ==
Date: Wed, 9 Dec 2026 10:33:02 +0000
Message-ID: 
 <LNXP123MB2075DEFB60D5B53231F24910B9552@LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=Adalogics.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LNXP123MB2075:EE_|LO0P123MB4300:EE_
x-ms-office365-filtering-correlation-id: 2fdb245c-1f71-41d2-fea5-08df55dfcdc5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: 
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|10070799003|56012099006|18002099003|8096899003|38070700021|261028144727099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info: 
 zhmnAE+q0oYIBtJ3RSrhm7CElh6vTxToWxFJdLMIA/KdYNSBVMbvR7Mbz4yC3OnoWqTT8iR9z/t0rDIIhdBXuoqwcP9ULl2rXWhF4+7ch/vCmXf4pR4NPbomEB/eKb7fILFdog6sP5jARV/2UdtOrBRjhs/ZVvsDEO19G7wwFPcOLJpbvqbOTaLYv4cxrMq1e344EDmaXCVnJYuJSz/S+D78LzqfhHjN0LjIUOJlHtd02GWtFVy5ae3vPZqNrOQJA0X3xfmW7Lcesq5I4vNSoh/NDG1VL3q04aVRLjUeETofa+2w7nbcAv+LMzQWpuHlZpA8gDpN3LVk+gzSkSzAdRWflnHDOW4xGrb01vP+Q7Zi6sY99KN0wpBfqrs8UJAebxHrnVJaFnTb1fq1t8dTP3Qn7AdMWAvZIef67kZbS0VmflWQ2NghKUyi+u4koPZaa+dLUdtCG92yfySb2TGG1ikSFYAhT1j/oRLWNcj9U+a+ho9GanR6E9ou1hzu/Jrmbt+zqDsQfVNCgdX+lUJV+Cxo4P4vXT6I1QZw8FCVgHwbwOYfzEh808gCalH2kt7LI07b4ITeVVwW2Es/tqCIxzi27oeaZwIF7t+ur/xBw+7uHZZA1l2OlXq9lFL4KTWsP1klhpm8accuftU5pC8XoNwh/dXBy0iCC+xPgFNtm5CZSeBKKvjruxFqEmb5YIm3/8smQb6vrO9JK0gIpyqS90PMx76prNoZ4bObEeOnhZk=
x-forefront-antispam-report: 
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(10070799003)(56012099006)(18002099003)(8096899003)(38070700021)(261028144727099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: 
 =?iso-8859-1?Q?jlUZSMmujdONet1Q0KyY1KCA69bUap6eNIC4ibqo8DEtkT/islftLmKSDh?=
 =?iso-8859-1?Q?G4PMhmMAVQTsYfryTqH7+oRCzgZq5Se7DLrDWpfc/8ZwcrCU1zbNpnQTOC?=
 =?iso-8859-1?Q?QPbZdA3ZPf9dSRqDclE8GHCmJfd4cvdwQ5O36WPVCCRGV1KfJbUDXxIwPQ?=
 =?iso-8859-1?Q?u+TJqeq58wNiSoXxj7DxsQD/cWdZG0/Z6kyMyx5RoEyifDrQblv6JDh2D6?=
 =?iso-8859-1?Q?MiSne49ti6i89lVPT8ua2Nl1CXx2gq5377ehV5U7u9gkaKxCXCUmA6pPtK?=
 =?iso-8859-1?Q?TjULNtWH306l21JG9lEzMfnJ+wkjEiZQ0DZacb7XY0Uxsch4fECduHXNVb?=
 =?iso-8859-1?Q?4ZhZ5EDSPSkUWHCPFHSM0QuMXH60GgzKMSx3Ih3ANdG+UzWMctgvzH7R9k?=
 =?iso-8859-1?Q?lKfo81l7sT+cBM8w/MS0DGcq0OefRv8P5tAUWcgbPbUS7WbM/rMCYaFgE0?=
 =?iso-8859-1?Q?607F8YnhgZWThEZmSH+jHFOTTknCHTMgXUOurloezEpU6JMsUNK/eK3fzj?=
 =?iso-8859-1?Q?84UI0pv8WTcIderyfBjGUVjMurpFpSBzmUfWqZ6pMp7T8FmkdOSIpCclyU?=
 =?iso-8859-1?Q?5rb2DpasNOpvOsf5RVIslHP4hWuuQ7/lj8vVKD116sPquFzX1zNpyRqTgm?=
 =?iso-8859-1?Q?1bP+r3AJ0GXGS8KlI2Tz+vKQ4vjLdyZX+0O7y/ESaoUGzMsY7BwmmioBOs?=
 =?iso-8859-1?Q?JqINgpqqK94URG3It1ikRiRrKAlwSyBHGzAJR0fysuu0nHLK/FpGNDWuZN?=
 =?iso-8859-1?Q?pUa9x2voOP+MUGlsMdS4SyRPttxl7Gyh7P8YWJnJLxE2/38LfS2/quEqNY?=
 =?iso-8859-1?Q?HdjgGXVBzg/sCt4zZQj5zX/kQMCXn06T0h1xj09DHUoZUrePl6+PJxExkO?=
 =?iso-8859-1?Q?OFILuJO3KiOO+HdA7GzQKcWAuCPbHAmoXPK+8ryfYu5/f3dQ0Zq+8R/D5d?=
 =?iso-8859-1?Q?qho533tFHE0QQS2c3LAVSUUJx8M/sGTTHYIbZ0HVVvfo8t5rn5FpVaQm8j?=
 =?iso-8859-1?Q?GjRJ3uuoCGpsMSl7iAw4XAI+vkqikTvoTvtvFzb5sNvsIikjkb+mMn507w?=
 =?iso-8859-1?Q?xWleULywGr8xe4NAQ6VHyC/WRBHyYVRygzdSho6/54yfJ/BDX7X5D2gtzr?=
 =?iso-8859-1?Q?xVz4FCD3oIr8SX8bjAmXe9wjfo1mVBuopzfi/k3P8Ym+InnM5zLksXtzAT?=
 =?iso-8859-1?Q?fDm3rSWufBAo+1w/lgf9W/+QCyPbe4Hp4MlCjFUUxLwXXk7QeV9kMUgGsQ?=
 =?iso-8859-1?Q?13GWOWpROG77TXXFnFp60f4EHCrG6pZ8iVZByZS2qPANUelQ/9ufZ1aicQ?=
 =?iso-8859-1?Q?LNTaHSQB4ZpfOHCDMEbA5f5UVcua5u57yTzFM4DfTTolPU02Rp4BPDlxL+?=
 =?iso-8859-1?Q?Zqyr+Gan2ahwdO2oPyJrqqaiQDnd+ym5BU7WqRmaIr/fUTSpFm69gaEpJz?=
 =?iso-8859-1?Q?RKFmWXfWss8yrsEokFdaH1gctFmOOZxWUXR0QFARXuG32BThRVyZD9adNM?=
 =?iso-8859-1?Q?6CfFIfBaLaQXX7aSzkynALQ+n1q/CmBQGagtXqxhziQLIdVQ9p6zncyoUC?=
 =?iso-8859-1?Q?grrsPb54RlTGR6uAOK0imENaKevmBJccPNdlUzJh0nswZkcf9jomXGnS+m?=
 =?iso-8859-1?Q?kZQJMPjwLnhnrXj5dV02+e0EGT/CwT+Ld54pF50MwNLcGsRkqvCO4LvVe3?=
 =?iso-8859-1?Q?+jdBlNHPtcbGqtA4EW0DdGKESDoupHth/e7PIkh+F9dr0KVTWxxLB1XdSZ?=
 =?iso-8859-1?Q?Ejryly2Utoh4thPVH8XwaalkobchuCpKh2qKn0LinwoRozPS7uKxANaBup?=
 =?iso-8859-1?Q?ZE9/V3XgBw6fo1DU94lD9KOtrX0K/i55TmPSHHFxb3vTx575TQxEexM29H?=
 =?iso-8859-1?Q?nI?=
x-ms-exchange-antispam-messagedata-1: pfVkclXMf5ilgA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Adalogics.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 2fdb245c-1f71-41d2-fea5-08df55dfcdc5
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 10:33:02.7214
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4a262c48-49eb-487e-893b-c5902e6682ae
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 
 8XToLUbF1OZoFXiU7Jx2COclhJ946MwTDbLjXANSfhu64kiZ1Y4wV4iuQHO9b/xp7NoNYu26lCbxfXAwkwPb1w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO0P123MB4300
X-MailFrom: Stephan@Adalogics.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: CPFCTPT7QY2XYNBBI4KGSI35E7MLZANL
X-Message-ID-Hash: CPFCTPT7QY2XYNBBI4KGSI35E7MLZANL
X-Mailman-Approved-At: Wed, 09 Dec 2026 16:55:34 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="iso-8859-1"
X-Content-Filtered-By: Mailman/MimeDel 3.3.10
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/5NEQPU7I5ZFAOQQ4XBHNIXCYT7NLGPXR/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hello,

I would like to report a security issue in ALSA, but as this list is public=
ly
archived I am deliberately not including any detail here. Could a maintaine=
r tell me
a private address, or another private channel, to which I can send the full=
 write-up
and a self-contained reproducer?

Kind regards,
Stephan
ADA Logics Ltd is registered in England. No: 11624074.
Registered office: 266 Banbury Road, Post Box 292,
OX2 7DL, Oxford, Oxfordshire , United Kingdom
