Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113BB606A339
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=EtfsGhE7;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mgMg8bDm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GKyf0hOb
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 61C49604E9;
	Wed,  2 Dec 2026 11:51:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 61C49604E9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208670;
	bh=7+OM08FpTkuVw6MHRtk6y4Q2YiiRKwCltXktguHqt4Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=EtfsGhE746PNtLL7Tjhlh/me54rQZeRiaeYuXYRSo2pIpzmpPkc+YqTpixBRV3O4W
	 Gd6cW75N/wcIfodGB3DL4lGlnqR1R7ALLdnp2uoqPtSKNwvj/mVD4Ek6REp5KkTryd
	 opcTAQXw34wotTEnSZwiCt+JOg1hWrUCmXMGE9J8=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id AEF8DF89B0A; Wed,  2 Dec 2026 11:38:10 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id E239CF89B0E;
	Wed,  2 Dec 2026 11:38:09 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7DE94F804D6; Mon, 30 Nov 2026 23:40:41 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796078437;
	b=cKW6jP9n3bjx8V22y9z4GC24nwYkP/8PlD7MYlWIlsmxIsOCxfrZ1Kikzm5YE6Ni3ZBi
	 mGXklyTZwudZD7lPPoJcb93q1s23yrFM+CZITqDqMiI6IvAq43m/zqGOImQYVIfaFxH4y
	 s+76dz6h05Toop2XUOGScK4kAsuxJt4B9oq40D0RTtVptonkF/o5iFUlg1LzegnatkS2c
	 EpvUIJ/pd1dPEDD36zAJGczYddNIGX/l1yGNVAvZf1ErQk3ab2Wqbxx31+vAYVu0hgUqv
	 KNHQT1DzFBIWBTS9dnxEJFJ4S+tf62MOEJfA4Z40Pm/n9FlgREcZX2MwRMHBSMlAQWw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796078437;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=7+OM08FpTkuVw6MHRtk6y4Q2YiiRKwCltXktguHqt4Q=;
	b=Gze6BeTQOJ+4/lsWBvVTXZo9m1sWQgxBlOP45q+Dqu4aNGrdm11UojkDG4YQTETj+QeE
	 lEVgHQlo8jb2i08SmE3DicBT4RMBEIOPgJNZeuJ1nXO6dE9OoF+jRzC2siGj8sChwyjKs
	 +tyW5ErD8Y4LNOVR6WsOeTzL1vGBmAVUh990evhtjeI+N8ULHcQu7u+/inTlaerso+PCF
	 6+hg2wQbSbz4uZAS4YXhMmnZ5yG/5mRY7nofDFqfVms4Z+yLAAaBGXrqyivKNO3fqWPh2
	 h2J7l+/Kmu7piULzYrqib6M1mfUnRF0OTO8QOiT7X11jI+AV4mLpgFmUNGmklngMe9A==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=mgMg8bDm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=GKyf0hOb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id D5277F8025F
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 23:40:34 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D5277F8025F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=mgMg8bDm;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=GKyf0hOb
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQIma4083113
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:40:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=8G8smYH4Y7L
	oV2oBlziDvIdwLCw9WLSumuJ1Bp8fppI=; b=mgMg8bDmSvS9h/75+ry0r3hwfXG
	g77l1lRGD4LuSqVx6p4roR1Q29MDswrd/9eqdTgREvvdx0/5ZXgpT9ev9ZsN+t3I
	5xFqfsfu0vA+ajVUltLfaDBGTkwRlcuev5BigGhWswIuTZ5Od8cdI4mTloOJQk04
	OQa2LxI17hf1iE3+uLsfy369xlaUHPXSir+u9c3Dr+UeEaTviJG0BI6uzRRr5ioQ
	qlvcW7FlP85E7iteCV9KRyI9OhaH6YXOEpjmlg811lo9O2QniFURUHnFk0IuHxyh
	1DG63cq9I/td4OC5UGfwdz0adqqurWZ+LbAYxblppkZuggh37lzPYZvt92w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98udagu1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:40:33 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93cb7f9bb86so2078272385a.2
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 14:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796078432; x=1796683232;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8G8smYH4Y7LoV2oBlziDvIdwLCw9WLSumuJ1Bp8fppI=;
        b=GKyf0hOb3VTkGpXgUWerLBZanHZiUq+YKHX8DypN8xZlLGRH6grYpyZ20HOZWjGl9d
         lLbMM0su1vNBuyBtWqd7B73uWhaj25+rm49xsMQLb2sYgSjknXm9DIdklmZcFfC33WMg
         MHUgYC/yXcBpKiL5XZzoa2/OfXamvYNeJLtiS2xcFd9czegJhiST0psIrYu/vBluTgO/
         aLzH6s7MbxRLOeArOFNqQO/kEhe9dsvajtsPtPBvcQBfpIVDbAiKiu/UjdaFOI+rQlMC
         bpLHYKsi39H3b71iko1UFcJPU3qLT4Z7UIXE/482A7OWYPlFy9Oxy0QF4t/MZwyDzL6h
         jHVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078432; x=1796683232;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8G8smYH4Y7LoV2oBlziDvIdwLCw9WLSumuJ1Bp8fppI=;
        b=QbPGRpWCurgATfWMnmRKjQqvlnGlab9qiUw+yFDBS+EDTd9lxiyN1d6g5QRIJGlDk1
         x7PFPIatYxWvw+IYIdqAF7x1MYfi6dB79qGgH6WI11OYq9nUQvViJaKteRSUJ9WXPXDa
         Kysoj0THdXuxWE421zv9Ibsb3Yfz1ZJylNN+FWv6tLJ+HamEhZ3TFD8WDNlaVrh85D9u
         /n472nuTOXm6IewWd+JZ3NEoou0QBsryDLGE4P5acK66i5SckvOfnBL1JeUaC0uN9Di2
         l88CBhRZP7SR+lv2zGuVZ6a2tJ7I5P6NlaeAK4gBgRQcBd8S7cvLPFCUKZHlzUQJpERm
         4ePQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFrwH+5Xsp9+LshOqwEQK6EE4GYzpIWs18+3J/w7xAxjI8GrQYJ6n1G40vbp5prXBNH9QHw0jrtfkYr@alsa-project.org
X-Gm-Message-State: APuU4Z/CRlICrK2rlw59EP8u1ZiG8CEbngKCpSPXM3fPhmoLq//6z3A/
	KA/RTmLeLuGJTjh6xupdBXi6aV8v0zVL+V/UGv8rm8XkuDZZJaoi10czbX07WQyShdguM+v0MZ+
	hprvTSg3TZwrWwhNgevQLXWK+ibApaEoq4GTqebC2WTsiTWddJ+dNylcnUBsHz9IXQw==
X-Gm-Gg: AZFdTZeC84gvOuqPa06Um6nTOoI/IkMLckvyp6ElydoJt3YNfSZVSRM4sUmDccX3B/e
	PL6C09QF6uYIeaarDMOBwkpKPmc6huEAhFkuB4Ohz9g136dpAYkB5IWsa8uNEnnEPQVsNb/N7nM
	7zU1Ggn1j/dD6dSyFW/+NssqqvZkQIgDh4IP0nOlZscjCWEbxvsoy8oETmS8wA08h6a/u72Vmuj
	WHBgYhhGIsEjchNFS4YKobK7hsKggTDGQLUZqI5gbkj65hs/ktvReEwoEQA70WlNtNDAA1Ov0Qz
	0aCOHt23pWg5stMqLNUwp3mguOdRGI7a84knIrIBS1yX+elnYnTP50lFx7UstoQzxZrW7WrAHYz
	zIiQHYLMvy+6YalHJWuniGSMLYRP6ttdOZZY1J59POuggG//jHS81+Uipb2vlT82T
X-Received: by 2002:a05:620a:2a0f:b0:93f:2aa8:c550 with SMTP id
 af79cd13be357-949ba95df8cmr6336865585a.26.1796078431783;
        Mon, 30 Nov 2026 14:40:31 -0800 (PST)
X-Received: by 2002:a05:620a:2a0f:b0:93f:2aa8:c550 with SMTP id
 af79cd13be357-949ba95df8cmr6336858685a.26.1796078431050;
        Mon, 30 Nov 2026 14:40:31 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab65cb42absm66697503f8f.1.2026.11.30.14.40.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:40:30 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Sanyog Kale <sanyog.r.kale@intel.com>,
 Mark Brown <broonie@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH] soundwire: stream: add multi-direction stream lifecycle API
Date: Mon, 30 Nov 2026 22:40:17 +0000
Message-ID: <20261130224018.20359-2-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130224018.20359-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130224018.20359-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5MSBTYWx0ZWRfXz0gAvJ06C0C5
 Wx6z0sehf/+nBX4Rf2zlpbG2hlr7gXupsM8GcDzPmusV7bf2UBQFDxfj++WQzwxI8Fmgzs+DKY2
 R0qNtF6ev8RQHlB7F3EnIBEO7mLtDTY=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0dfb61 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=b_-vVuZpxMNaxh346j0A:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5MSBTYWx0ZWRfX8qLffwpdD+Eg
 2RTFMuXVZvCWFoeXP9MQgo2ilfhmRIxp65U+8aRAMN5oH5Az5UcQaXtWVmV0+KQ0nFISIVzdmwP
 IipfYaoKujp6KCzWFTvakNTZVXOFNedEJZtQrcezQvCj0KSBXPiXqP3bwqNExScQUtozekPHW2Z
 n0L9r1IUUf8PiB38R6tdYpC2kldTQW5bg2ZFNYSqa9z8W6XE9O+LIuk29ecPSNh74WIVxeXeInt
 CLPi3KF9gvS/1h7WA9JO29hBvQBBoEgLms8XPMImuUfctfSMXFQ1Fj9IY2pJqXFB61xuxhkvq8B
 I46lcI3g8niMLsQ9G1crVyHatD6JZZMt6tpttuwZSl73+HLb5KKvCuJ9Zw7FQq4oDARYMFumsJF
 dtZQLtLCiJ4PR3k4mgwurP2XLG/SHyEyb7Ja9MtSzlaRRkody+ljjRoPqbG/e2mbJjd0foSv2n3
 +yfPlqkyipyGQp74nmA==
X-Proofpoint-GUID: Q8vGMF-u3Km6XFw2WH_jS7q_v7MBHOnB
X-Proofpoint-ORIG-GUID: Q8vGMF-u3Km6XFw2WH_jS7q_v7MBHOnB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300091
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: BYFUCQSGSOPDYDTVWNYNGG5G2ANBQW7Y
X-Message-ID-Hash: BYFUCQSGSOPDYDTVWNYNGG5G2ANBQW7Y
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:35:10 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/BYFUCQSGSOPDYDTVWNYNGG5G2ANBQW7Y/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Add sdw_multi_direction_stream, a lightweight group that aggregates one
or more sdw_stream_runtimes that share a lifecycle on the bus.  New
entry points:

  sdw_multi_direction_stream_alloc / _release / _add
  sdw_prepare_multi_direction_stream
  sdw_enable_multi_direction_stream
  sdw_disable_multi_direction_stream
  sdw_deprepare_multi_direction_stream

A multi-direction stream group with a single constituent behaves
exactly like the direct sdw_prepare_stream() path, so callers can use
this API unconditionally without having to branch on how many
directions a dai_link uses.

Groups with more than one constituent currently iterate the per-stream
primitives with all-or-nothing rollback on prepare/enable errors.
This already gives callers a uniform API and well-defined failure
semantics but still triggers one bank switch per constituent stream.

The follow-up step is to split _sdw_prepare_stream() and
_sdw_enable_stream() into "params" and "commit" halves so the group
can program every constituent stream's bus parameters first and then
trigger a single do_bank_switch() across them.  That is left out of
this change to keep the diff reviewable and because it touches the
SoundWire core state machine; it can land on top without changing
the public API introduced here.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 Documentation/driver-api/soundwire/stream.rst |  43 ++++
 drivers/soundwire/stream.c                    | 184 ++++++++++++++++++
 include/linux/soundwire/sdw.h                 |  37 ++++
 3 files changed, 264 insertions(+)

diff --git a/Documentation/driver-api/soundwire/stream.rst b/Documentation/driver-api/soundwire/stream.rst
index 58b05f2d0b0e..c8f593f2ee4f 100644
--- a/Documentation/driver-api/soundwire/stream.rst
+++ b/Documentation/driver-api/soundwire/stream.rst
@@ -518,6 +518,49 @@ typically called during a dailink .shutdown() callback, which clears
 the stream pointer for all DAIS connected to a stream and releases the
 memory allocated for the stream.
 
+Multi-direction stream lifecycle
+================================
+
+Some dailinks run more than one sdw_stream_runtime that must come up
+and go down together on the bus: for example a WSA playback link whose
+V/I-sense capture ports have to track playback prepare/enable, or any
+multi-direction codec-codec link where the FE opens a single substream
+but the BE drives one runtime per direction.
+
+The SoundWire core exposes a lightweight group, sdw_multi_direction_stream,
+that aggregates one or more sdw_stream_runtimes and lets the caller
+drive the shared lifecycle through a single API:
+
+.. code-block:: c
+
+  struct sdw_multi_direction_stream *sdw_multi_direction_stream_alloc(const char *name);
+  void sdw_multi_direction_stream_release(struct sdw_multi_direction_stream *md);
+  int sdw_multi_direction_stream_add(struct sdw_multi_direction_stream *md,
+                              struct sdw_stream_runtime *stream);
+
+  int sdw_prepare_multi_direction_stream(struct sdw_multi_direction_stream *md);
+  int sdw_enable_multi_direction_stream(struct sdw_multi_direction_stream *md);
+  int sdw_disable_multi_direction_stream(struct sdw_multi_direction_stream *md);
+  int sdw_deprepare_multi_direction_stream(struct sdw_multi_direction_stream *md);
+
+A group with a single constituent is handled by calling the matching
+sdw_prepare_stream() / sdw_enable_stream() / ... directly, so callers
+sdw_prepare_stream() / sdw_enable_stream() / ... directly, so callers
+that may or may not need more than one direction can use this API
+unconditionally without branching on the count.
+
+With more than one constituent the primitives iterate the per-stream
+calls in insertion order, with all-or-nothing rollback on prepare and
+enable errors: on failure at step N the API tears down streams 0..N-1
+in reverse order before returning the error, so the bus is left in the
+same state it was in before the call.
+
+Current limitation: each constituent still triggers its own bank
+switch, so a two-direction group costs two switches on prepare and two
+on enable. The public API is final; a later change can split the
+per-stream primitives into "params" and "commit" halves so the group
+can program every constituent's bus parameters first and then issue a
+single do_bank_switch(), without breaking callers.
+
 Not Supported
 =============
 
diff --git a/drivers/soundwire/stream.c b/drivers/soundwire/stream.c
index eccb279ea662..84d349c6663f 100644
--- a/drivers/soundwire/stream.c
+++ b/drivers/soundwire/stream.c
@@ -1884,6 +1884,208 @@ int sdw_deprepare_stream(struct sdw_stream_runtime *stream)
 }
 EXPORT_SYMBOL(sdw_deprepare_stream);
 
+/*
+ * SoundWire multi-direction
+ *
+ * The multi-direction acts as a lifecycle coordinator across multiple constituent
+ * streams.  Today the lifecycle primitives (prepare/enable/disable/
+ * deprepare) are implemented by iterating sdw_*_stream() on each
+ * constituent stream; this already gives callers a single API surface
+ * and a well-defined atomic rollback on error, but still performs one
+ * bus parameter recompute + bank switch per stream.
+ *
+ * TODO: coalesce the per-stream bus programming + bank switch into one
+ *	 pass across all constituent streams.  This requires splitting
+ *	 _sdw_prepare_stream() / _sdw_enable_stream() into "params" and
+ *	 "commit" halves so that params for every constituent stream can
+ *	 be programmed before a single do_bank_switch() is triggered.
+ *	 Left out of this RFC to keep the diff reviewable.
+ */
+
+/**
+ * sdw_multi_direction_stream_init() - initialise a caller-owned handle
+ * @md: multi-direction handle to initialise
+ * @name: identifier used in diagnostics
+ *
+ * For callers that embed the handle in their own state (e.g. dai_link
+ * drvdata) to avoid allocation on PCM hot paths.  The paired teardown
+ * is a no-op; callers must not invoke sdw_multi_direction_stream_release()
+ * on a handle that was set up with _init().
+ */
+void sdw_multi_direction_stream_init(struct sdw_multi_direction_stream *md,
+				     const char *name)
+{
+	memset(md, 0, sizeof(*md));
+	md->name = name;
+}
+EXPORT_SYMBOL(sdw_multi_direction_stream_init);
+
+/**
+ * sdw_multi_direction_stream_alloc() - allocate a SoundWire multi-direction
+ * @name: identifier used in diagnostics
+ *
+ * Return: a new multi-direction handle, or NULL on failure.
+ */
+struct sdw_multi_direction_stream *sdw_multi_direction_stream_alloc(const char *name)
+{
+	struct sdw_multi_direction_stream *md;
+
+	md = kzalloc(sizeof(*md), GFP_KERNEL);
+	if (!md)
+		return NULL;
+	md->name = name;
+	return md;
+}
+EXPORT_SYMBOL(sdw_multi_direction_stream_alloc);
+
+/**
+ * sdw_multi_direction_stream_release() - release a SoundWire multi-direction
+ * @md: multi-direction handle
+ *
+ * The constituent sdw_stream_runtimes are not freed; the caller still
+ * owns them and must release them with sdw_release_stream().
+ */
+void sdw_multi_direction_stream_release(struct sdw_multi_direction_stream *md)
+{
+	if (!md)
+		return;
+	kfree(md);
+}
+EXPORT_SYMBOL(sdw_multi_direction_stream_release);
+
+/**
+ * sdw_multi_direction_stream_add() - add a stream to a multi-direction
+ * @md: multi-direction handle
+ * @stream: stream to add
+ *
+ * Return: 0 on success, -ENOSPC if the multi-direction is full.
+ */
+int sdw_multi_direction_stream_add(struct sdw_multi_direction_stream *md,
+			 struct sdw_stream_runtime *stream)
+{
+	if (!md || !stream)
+		return -EINVAL;
+	if (md->num_streams >= SDW_MULTI_DIRECTION_STREAM_MAX)
+		return -ENOSPC;
+	md->streams[md->num_streams++] = stream;
+	return 0;
+}
+EXPORT_SYMBOL(sdw_multi_direction_stream_add);
+
+static int multi_direction_rollback_prepare(struct sdw_multi_direction_stream *md, int upto)
+{
+	int i;
+
+	for (i = upto - 1; i >= 0; i--)
+		sdw_deprepare_stream(md->streams[i]);
+	return 0;
+}
+
+static int multi_direction_rollback_enable(struct sdw_multi_direction_stream *md, int upto)
+{
+	int i;
+
+	for (i = upto - 1; i >= 0; i--)
+		sdw_disable_stream(md->streams[i]);
+	return 0;
+}
+
+/**
+ * sdw_prepare_multi_direction_stream() - prepare every constituent stream
+ * @md: multi-direction handle
+ *
+ * On error, any streams that were prepared successfully are rolled back
+ * (deprepared) so the caller always sees an all-or-nothing outcome.
+ */
+int sdw_prepare_multi_direction_stream(struct sdw_multi_direction_stream *md)
+{
+	int ret, i;
+
+	if (!md || !md->num_streams)
+		return -EINVAL;
+
+	for (i = 0; i < md->num_streams; i++) {
+		ret = sdw_prepare_stream(md->streams[i]);
+		if (ret) {
+			multi_direction_rollback_prepare(md, i);
+			return ret;
+		}
+	}
+	return 0;
+}
+EXPORT_SYMBOL(sdw_prepare_multi_direction_stream);
+
+/**
+ * sdw_enable_multi_direction_stream() - enable every constituent stream
+ * @md: multi-direction handle
+ *
+ * On error, any streams that were enabled successfully are rolled back
+ * (disabled) so the caller always sees an all-or-nothing outcome.
+ */
+int sdw_enable_multi_direction_stream(struct sdw_multi_direction_stream *md)
+{
+	int ret, i;
+
+	if (!md || !md->num_streams)
+		return -EINVAL;
+
+	for (i = 0; i < md->num_streams; i++) {
+		ret = sdw_enable_stream(md->streams[i]);
+		if (ret) {
+			multi_direction_rollback_enable(md, i);
+			return ret;
+		}
+	}
+	return 0;
+}
+EXPORT_SYMBOL(sdw_enable_multi_direction_stream);
+
+/**
+ * sdw_disable_multi_direction_stream() - disable every constituent stream
+ * @md: multi-direction handle
+ *
+ * Disables are best-effort; the first error is returned but all streams
+ * are walked so the bus ends up quiesced.
+ */
+int sdw_disable_multi_direction_stream(struct sdw_multi_direction_stream *md)
+{
+	int ret, first_err = 0, i;
+
+	if (!md || !md->num_streams)
+		return -EINVAL;
+
+	for (i = md->num_streams - 1; i >= 0; i--) {
+		ret = sdw_disable_stream(md->streams[i]);
+		if (ret && !first_err)
+			first_err = ret;
+	}
+	return first_err;
+}
+EXPORT_SYMBOL(sdw_disable_multi_direction_stream);
+
+/**
+ * sdw_deprepare_multi_direction_stream() - deprepare every constituent stream
+ * @md: multi-direction handle
+ *
+ * Deprepares are best-effort; the first error is returned but all
+ * streams are walked.
+ */
+int sdw_deprepare_multi_direction_stream(struct sdw_multi_direction_stream *md)
+{
+	int ret, first_err = 0, i;
+
+	if (!md || !md->num_streams)
+		return -EINVAL;
+
+	for (i = md->num_streams - 1; i >= 0; i--) {
+		ret = sdw_deprepare_stream(md->streams[i]);
+		if (ret && !first_err)
+			first_err = ret;
+	}
+	return first_err;
+}
+EXPORT_SYMBOL(sdw_deprepare_multi_direction_stream);
+
+ *  - A playback-only ASoC FE whose BE link carries both the audio stream
+ *    (RX direction on the wire) and a companion V/I-sense capture
+ *    stream (TX direction) that the DSP consumes; the two directions
+ *    share the same clock and must be enabled atomically.
+ *  - Companion-amp device-to-device (D2D) streams that mirror a host
+ *    stream.
+ *  - Any set of streams that need one bank switch rather than N.
+ *
+ * Each stream still lives in its own sdw_stream_runtime; the multi-direction is a
+ * lightweight container that coordinates the lifecycle.
+ */
+#define SDW_MULTI_DIRECTION_STREAM_MAX	4
+
+struct sdw_multi_direction_stream {
+	const char *name;
+	struct sdw_stream_runtime *streams[SDW_MULTI_DIRECTION_STREAM_MAX];
+	unsigned int num_streams;
+};
+
+struct sdw_multi_direction_stream *sdw_multi_direction_stream_alloc(const char *name);
+void sdw_multi_direction_stream_release(struct sdw_multi_direction_stream *md);
+int sdw_multi_direction_stream_add(struct sdw_multi_direction_stream *md,
+			 struct sdw_stream_runtime *stream);
+
+int sdw_prepare_multi_direction_stream(struct sdw_multi_direction_stream *md);
+int sdw_enable_multi_direction_stream(struct sdw_multi_direction_stream *md);
+int sdw_disable_multi_direction_stream(struct sdw_multi_direction_stream *md);
+int sdw_deprepare_multi_direction_stream(struct sdw_multi_direction_stream *md);
+
 int sdw_stream_add_master(struct sdw_bus *bus,
 			  struct sdw_stream_config *stream_config,
 			  const struct sdw_port_config *port_config,

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
