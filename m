Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D5A606A338
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=WN1ClMVg;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BQsv+j3S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NVxB9g22
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id DCAF3604A4;
	Wed,  2 Dec 2026 11:50:43 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz DCAF3604A4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208653;
	bh=UrE7Zt2Q5RO2F9Lc06Lt0v5Ae8WQZsznXAc/G9hG7+w=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=WN1ClMVgUzRSVUrr/o5fZs/8X0XT5t+9u3IA3YOkonfGfsPOFybLkF9SaE2tSbp6v
	 fDJiKRH9ZcyMj2//fuvB5J83e/JK1fiPU9CyjdWxzYexh99LANQyjJwgN+xc7pRsUB
	 z95nTcIclAZ0UNpOZmBV5C4TSwuBtVWLeS8b9b+I=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D4683F806DD; Wed,  2 Dec 2026 11:38:05 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 334EAF89AF4;
	Wed,  2 Dec 2026 11:38:05 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 06A74F80525; Mon, 30 Nov 2026 23:40:40 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796078435;
	b=SOosggCN0S3/Me7xAvgwPm2gFYgzK7ZA+c1ZCJJdjrFa0FbLKS+kvSAQSrxoQBRiNCkn
	 RFh7vkbj3UkDP1hiCD9oogH0arxIjyPxUvCQdsZkRJZZE9+LY0NgJNFk8gtYe56DjRs2Z
	 DVXukSbB7Shju4xXqIvB+02O8IMpOPsyxKITPCGq2zq07o1MNkh8v3LPltTFRaXFE/fib
	 TAUmH45jpF2Zb1ntzRO6ss9frlu8EBRkAliNhvNlu3IbUQbG/aLWLKs494Hzd7Z1ZbhYY
	 dIdLmOzSyBDiuXevVhg0huVzTFWOoSpj2noFED1eVHzwK3GEoVbB9E+hQPqaJajjCfg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796078435;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=UrE7Zt2Q5RO2F9Lc06Lt0v5Ae8WQZsznXAc/G9hG7+w=;
	b=LOOHkX3Xszh/LjbPdStzpvbr2HS9a3CRIXu0vjgkVLTEoQttZO0F9UBHqqasF8xa6qoG
	 +WBW0w/KaLg3eNYn3vRq+2SCY39uyLoCFA2TtyanE1ECjasBO8t4OUg4A1Eu2oKrNEJwM
	 Fqs18UxUC1Ng334uGMCQPyp3H5Jx2mvWkAp/2gT53m6OkiyNkEtRTbpjjIFxO2Kw1YIM7
	 La20kbQUt9uphmFZ4c8P3gulq9QnzHXBTdqQNlqw3XwGJIuxQlVhiLAlBqn81s+YDcYpX
	 TMDcZdrMfLXtH069iz+bUa9Tw4pjowiQfPFgQTfKc1Ze0WDjtbEjM7G5aqIRKdB2cPw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=BQsv+j3S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=NVxB9g22;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 2D7D9F8021D
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 23:40:33 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 2D7D9F8021D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=BQsv+j3S;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=NVxB9g22
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQEBs486627
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:40:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=IV5KP2kFg37VY9giXGuFf/rCi7TXj7HTUCo
	njf2lTII=; b=BQsv+j3ScmKvX6cTpjfREU+l3o98SDgirY+n8N+lfM9LxJ4eM5v
	OWEGWtyAX89WCCS/VeczXAsYnZS4Uq9Nk0C7ljGKJM1sHbYefQVB1eV9ZCsXMLJT
	9BM8ZZpkcezUrXstyR4tsI2rUGdPy0opDanpeFXUbFN6y4ShAr9FKGMBwb+z41LC
	YyKS8IWyodsLZjzkbEOJnsFghtUzeQ6qt5JZxNpz5zgqF2PdRJRFGyhH8Pp9vzKv
	YUu3DNSEOADIv9RENFOBxqJwfz62elGJrtEayJn9q1Ga3aV2sVWJCr3DSFbTNDrO
	uuWaB5CaXICsU72vA3XaUVYped1BFy5WlAg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyjqaf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:40:30 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-947a607ec40so1123075385a.3
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 14:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796078430; x=1796683230;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IV5KP2kFg37VY9giXGuFf/rCi7TXj7HTUConjf2lTII=;
        b=NVxB9g22tg7Zd6VbcNgDALNvXxNPr1pBpcScFCiBuubw+j0ifkbS41+F9buWzKtIk2
         4E8DvGHSEB9qZ53fZmjBODT3qDX4WiU/FtceOaopBLen1+ALaKeX5nDJe+euDxrApBpb
         A0QLbpMkrp4km7SxfoaazsUzUI8yylprjlKTzqcomlw+jVEmyNUNcrYd0i0jeTv3Byya
         QvTyhq7n0D8TiADpOtPzfakFw0juar40r6F+hMIaI5hsMCRcnAZKn2aRLZJa4mfUbwIl
         ipPI1WT1MYne5+fSV4AH+h1xkWxj6Ughy9MUjZA2YtFtO8VMMY6VapEbMZy4ADa4AC3K
         Xdmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078430; x=1796683230;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IV5KP2kFg37VY9giXGuFf/rCi7TXj7HTUConjf2lTII=;
        b=m0WtNJMgHrvK/YYgxC7yR7GGWIEFuJal009Gl9xdRKtlj9/7VLDTEJsiNy1oEuQDGX
         YG9xcFflhGKeuzLX5zY5iiLA8bKxz1FlFxIwYOVVaNJsbC1s2mBdcWhXAx1Q/LKvbDi2
         r8/NwQfoyMIf13VdzFyROIf2mZYGtVOZ5u9zcXBa7lDN8bWDws1nZHq1zuEEFJOROjub
         XhWUkp2W15GlRC3m7JcjZ/Ruk0TL7dnZU0eZSKhGZS7J1OD2Z2Va9YS4SYxyWFilmUB9
         55wyj68vgbRkcairJma3Op/YAYOh2P7b41ep9/McNc97+rO0Zv6V76xTl8VyW04aO5V3
         RRMA==
X-Forwarded-Encrypted: i=1;
 AL+hErHsm5tZ1Q4q7c4oo87I6Mn4UTXeHMao40OYOL4S+QUD9JzgBfn/4gYKK0jekDT/5qpHdGx36g9llWrs@alsa-project.org
X-Gm-Message-State: APuU4Z/f7Zb2hpftDWYWnt/fdYjbTmbhUKwB5cyTMy8tWVhVGcMoTVL6
	SIYkp+kHrjvewevS9lWdxLJjbgZ8/3nJT7/4r/iJjvlScTJ/ltzE6tDR2Hs8r1xl0MZVT8L6YAU
	JEjABpYBj4qebWzAs1ihTNutTB0sMQKGFLrtFia2I4nOldKooiXAgXCj4/CvrtooJ2Q==
X-Gm-Gg: AZFdTZfGHYtUd7+VzdfkY2tylkijQgXV73bWuA2O+wqJD10BzHj8lGOZdpD5dviUeeT
	kmqno6VYDrLDyitaw9YXjwI+9CUgWhzQfiyYz659Xc+wfCYt/xcj1VzlFN/hOFo9qQ249olTl+9
	1MaYZdkqau71I/JUqVhAHVIBE/z7PQfGOJhdkwfqUD5eBMvDhjF666rYDZx0tLtXemn+7UTE51Z
	bCSznSZc7BXVVaLDY53l5Lm7dlYoevajInJnzY78wgLKD5vGnT+ii0Yq+Ae+VdEtOZqgRmWxj0T
	Xqe2CPNIna8UfJW+Ws63lfxYSQpdZn86vYqqv8kxfvcS7EObzdzGc4JfMQCbxW4h2QhiSx8P4lA
	Bdum79wbWJpODmwT6MEPzSHuAe6aQKamnyeaA/pHcfGFCfXwM+yVjdDw9X0RbnXAR
X-Received: by 2002:a05:620a:2610:b0:947:920d:3408 with SMTP id
 af79cd13be357-949bab188famr6789294985a.46.1796078429459;
        Mon, 30 Nov 2026 14:40:29 -0800 (PST)
X-Received: by 2002:a05:620a:2610:b0:947:920d:3408 with SMTP id
 af79cd13be357-949bab188famr6789289185a.46.1796078428793;
        Mon, 30 Nov 2026 14:40:28 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab65cb42absm66697503f8f.1.2026.11.30.14.40.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:40:28 -0800 (PST)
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
Subject: [RFC PATCH 0/2] soundwire: multi-direction stream API
Date: Mon, 30 Nov 2026 22:40:16 +0000
Message-ID: <20261130224018.20359-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5MSBTYWx0ZWRfX9kExCyg0fDnr
 h8681+uQJlVBPKMr4yB1yvdfI6QCoOGdLRdY6UvrTJ/MhKoTtt+SANSRA8TBTiLDMi8h0AL98xD
 MVDF3BbTSYi0J8Fra+mV8o/KkN6m3YY/Od76aRyH5dNWCUl3TIKItpqqqluaBwY7a6ssL1tHATB
 efkigZmByJWc0BGgdZLr2epVL1OHeVwGDS0nfSZ9FRoZvK+9q3g619P6+/KN8JSdfXblO5H4QoY
 ilXdsJjKwU0hRWlPs+g5NP8MpNJgGOrRUdHGXcsxfg/s1hTbrHBYDRlvjW6S2zVnzJcV/jPzn1K
 TTZAuc0K/C7bt3M5RS8uYBWAcbjfDqmCYGWoPl88XbulOf9C2cTHWuRaHgvopVmqxNI19ccQC6x
 N3k6XDkq5GIevpWdA3VYzLhcQCuOHSYDUUBOEPnH5/hzu5/lnZnRlBLqgULyO+1vU8QLRvByKkY
 NLNW7aGUjHAhMwm4zCQ==
X-Proofpoint-ORIG-GUID: NDdJZi8xSGCo426R7YPkz9vQA8_7hAq1
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0dfb5e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=tSXitxaNE1rt3D8SdI0A:9
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5MSBTYWx0ZWRfXyio2Vpf/JanM
 cRd4dxJKLV/blAryDrWCGmAdW2EUtokEwwLsjsGzlLtFKTxNVPIEb8o5xnCBilP/9g6YrkDHBk2
 Tkeyli3FBj8Hk56wUHsEv4sRc6kpUls=
X-Proofpoint-GUID: NDdJZi8xSGCo426R7YPkz9vQA8_7hAq1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300091
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 3S4F4F5HY7RCDP2XNWXPL5VBOPKY4YW2
X-Message-ID-Hash: 3S4F4F5HY7RCDP2XNWXPL5VBOPKY4YW2
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:35:06 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/3S4F4F5HY7RCDP2XNWXPL5VBOPKY4YW2/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

During Speaker Protection patches for Qualcomm SoCs, Pierre suggested
that we should add support to multi-direction in sdw_stream.

This patchset is to start that discussion on how these apis should look
like.

Some SoundWire codec-codec links drive more than one direction on the
same BE and the two directions are coupled on the bus: they share a
bring-up sequence and want to fail or succeed together. The first
in-tree case is WSA playback plus V/I-sense feedback on the same BE
(DSP speaker protection and thermal/excursion feedback).

Today callers like sound/soc/qcom/sdw.c hand-roll that: call
sdw_prepare_stream() / sdw_enable_stream() per direction, open-code
rollback when the second direction fails. The branching lives in
every driver that wants a multi-direction codec-codec link.

-- DO NOT APPLY THIS PATCH ---

This RFC proposes a small first-class object for the concept, so the
coupling is expressed in the type rather than left to caller
discipline:

  struct sdw_multi_direction_stream;

  void sdw_multi_direction_stream_init   (struct sdw_multi_direction_stream *md,
                                          const char *name);
  struct sdw_multi_direction_stream *
       sdw_multi_direction_stream_alloc  (const char *name);
  void sdw_multi_direction_stream_release(struct sdw_multi_direction_stream *md);
  int  sdw_multi_direction_stream_add    (struct sdw_multi_direction_stream *md,
                                          struct sdw_stream_runtime *stream);

  int sdw_prepare_multi_direction_stream  (struct sdw_multi_direction_stream *md);
  int sdw_enable_multi_direction_stream   (struct sdw_multi_direction_stream *md);
  int sdw_disable_multi_direction_stream  (struct sdw_multi_direction_stream *md);
  int sdw_deprepare_multi_direction_stream(struct sdw_multi_direction_stream *md);

A group with one constituent behaves exactly like calling the matching
sdw_prepare_stream() / ... directly, so callers can use this
unconditionally instead of branching on dai_link->multi_direction_codecs.

prepare/enable do all-or-nothing rollback: on failure at step N the
earlier streams are torn down in reverse order. disable/deprepare are
best-effort (first error returned, all entries walked) so the bus
always ends up quiesced.

sdw_multi_direction_stream_init() exists for callers that want to
embed the handle in their own state (dai_link drvdata) and avoid any
allocation on the PCM hot path; _alloc() is kept for callers that
prefer a heap handle. Both expose the same lifecycle entry points.

Patch 2 illustrates the shape at the call site by converting
sound/soc/qcom/sdw.c. qcom_snd_sdw_prepare() and _hw_free() lose their
hand-rolled rollback and funnel single-direction and multi-direction
links through the same code. Patch 2 depends on the WSA
speaker-protection series for the multi_direction_codecs dai_link
flag; it is included here to validate the API shape and is not
intended to land through the SoundWire tree.

Open questions
--------------

1. Future: coalescing the bank switch.
2. SDW_MULTI_DIRECTION_STREAM_MAX is set to 4 - comfortably covers
   WSA+VI (2) and leaves headroom for future TX+RX+companion-amp
   topologies. Let me know if a different ceiling or a growable
   backing array is preferred.
3. Bank switching.

Build-tested and exercised on Qualcomm X1E (Glymur CRD) and Lenovo
ThinkPad T14s Gen 7 with the WSA speaker-protection series, which
is the first in-tree user of a multi-direction codec-codec link.


Srinivas Kandagatla (2):
  soundwire: stream: add multi-direction stream lifecycle API
  ASoC: qcom: sdw: use multi-direction stream lifecycle for
    prepare/hw_free

 Documentation/driver-api/soundwire/stream.rst |  50 +++++
 drivers/soundwire/stream.c                    | 202 ++++++++++++++++++
 include/linux/soundwire/sdw.h                 |  39 ++++
 sound/soc/qcom/sdw.c                          | 113 +++++-----
 4 files changed, 353 insertions(+), 51 deletions(-)


base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
-- 
2.53.0

