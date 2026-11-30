Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3023B606A33A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=NQ32g9Wr;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kQwc7ujO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kvSgh3T8
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 845D3604D2;
	Wed,  2 Dec 2026 11:49:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 845D3604D2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208550;
	bh=0gwlcbJhxnlTlsQM8FeeE3B9SmElR0ONPicALKxPKp0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=NQ32g9Wrrxg04qpGBpjSPNyDWbjYbd1EeBIRL4mWaD/yO+peXUu3yVJmEAA4/juvg
	 CW5io60KlpOUyRHL5D2lhSp6xZkQ5hvYah16hBE+olRfGG4VqV7ScKymCwzKs6nBD1
	 YWhlQdzy/QEGwDaUTVriYi0iF7oXc+4r0sRiDX+4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BFF07F89A54; Wed,  2 Dec 2026 11:37:39 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4B24CF89A53;
	Wed,  2 Dec 2026 11:37:39 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 42867F8026A; Mon, 30 Nov 2026 22:23:53 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796073827;
	b=aj+j/jktbAPBZeXQ8nr+pmc0mrsZrTc+Q4o45EvGoNgSwGA9CDFuifG6qoLLJgqpgU9K
	 1cMHoNILan8GcVRqYaUT346lB+q2FbTbY8Ontu62H5fR18LT3KsMhkYAjln/ENZm7+ocl
	 6ypCHb9ORO0zD4CPKEyVUID6oCszTDsH06ONvbQUxp939K53J3qoM00MoUJVtich5v47Z
	 /koE2QPQHyqNxwa4Hrm+/ka4P2KTvuhmoNTgpOUE8bM8VlDALVR3Wm2tShnIeyYpEF3Qk
	 okSPjp8rB0g1zySZS8zgyBGl/FoRFQdrnICaqb0T+iIdv+tVCDyMit9vDKBWS7rLijQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796073827;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=0gwlcbJhxnlTlsQM8FeeE3B9SmElR0ONPicALKxPKp0=;
	b=pfS/VWEN8DwuUn8EVQU1OWznQk79dUWmhzB3xa9C2iuMezWRNMe+401vuhi/Uy1r3Otq
	 A+tOqxiLNhQho35ogpABRWardpNustK7zlYRmAMP+SpPOTOu4f8/53MwhR4bMjtb4CdHm
	 TlmhfRrtVF/Z+wvE/F6Xv/rLaR5Hpp9/0Lc46op09BJqxY2sVV2rvQ29bkvKeywPrVgrT
	 FcVrtgjtgQXMHfkI/qSUF5gnR39Srs54xgSFVRhRzRu+/MPEnRuX67+QaYZsygpyooZwp
	 p8MQvOg0LP+wyX4pEZ7DniRUriUyvNlVGpctmEHNYgdx7+6f5U1e7diH5PwBVhAgGlg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=kQwc7ujO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=kvSgh3T8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 98777F8026A
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:23:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 98777F8026A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=kQwc7ujO;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=kvSgh3T8
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQHY91826513
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=FP8EUaJ239u
	yuZKmC3kddc3HANbFrANSKmUxGoQRDZI=; b=kQwc7ujOwdGpBW4k6rLoGd5aSM+
	G6OvyouPgFgNzaS6L6t5pET/RYfYfncMqe0BL3H5upVDS0+HB/iXA3CmByVxEexU
	ulRO4YpGs99VNLd8GgjL4QBlpG9bDfMKxQCeurCasM59ES+sN4KixcSWlVM57CfS
	1+k9i2TzwtgJdsWErryS9KJv6K4fIFss23FGvmz6vYa9GxxuVNdD+Nb4IOTKVR51
	B9CQcPhNRgDLbtZo9coT5lShF+san8XDihyc+n2nI3qAzkDxB4MpwNPjWYfQyJW3
	6557nC8eGSWoMr0V9rKyTodUADNBNjXc52j6wuWamKO2pr2VENu1uz4EXeA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3h8ef-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:44 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94967c6d4f4so1237364585a.2
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 13:23:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073824; x=1796678624;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FP8EUaJ239uyuZKmC3kddc3HANbFrANSKmUxGoQRDZI=;
        b=kvSgh3T8si1jvvHsHEeg/UVveekpmx+uM2ozUgU7FfIUz/hUq8WHjg+mHjrc1IK9k/
         TW/bCUMDh5eP3kFC/dl9jMkHNoKqcDz30OK/ZDZjVnPSc2i7pTVlKSBEG/oLLtaux607
         YUxnwu4DyWg6STpEyT2FFSJwoaElZeBBjUPYddvr98q/TOgjZyboF9fVDyNyd3fgREQU
         tuB0mOzy6JCvWnhvKiFAMqcZaQ8Pr2AbT7aRq+OFjMm9mAYtM4/HNzIzfW9MR0Ol47jv
         XzoT/k/pRVqG+VFTBjOYel3UyDps+cwMshCCrqOb1grDnFlok7xjwNUS70HPz2x4T8mU
         bLiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073824; x=1796678624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FP8EUaJ239uyuZKmC3kddc3HANbFrANSKmUxGoQRDZI=;
        b=HxoPcezVQ+Hc9cAY6QWI11MRa4kMl6rHc2SaBI566Y2bjdOSXwuk17hQSRWN7qzcxU
         yk311Rl1jjwemuwau9CsBEm5eu1vXARmDes3DkFNBm3HvjT+mbbFglNgYEWhTysEDdUV
         zZbZJay8AvdJSaseS7HhTGiHKmlcWfoZV0AjRn52MXIll1w/VEewFuKAYo5OhY2bT3Ku
         pJPnuavkSaTZsD72vMSp+MbZnHu8v5QKfXvb+OgmzwtlSI6XiBPauvLv6rNklk7IAatD
         KltaVMaENVbN87WN2nSptAt8ZwMBPcD44+TnPq88e5s1pB73d/Zww3l5o+uPdDYVT09q
         Ierw==
X-Forwarded-Encrypted: i=1;
 AL+hErEkmMqh62dweWNlNOaBOa8uDRiZQwpnaYLTiiSI+3JkN34BZe4vfXrSk2afgF9pHgC0x7lVhFRnHDAf@alsa-project.org
X-Gm-Message-State: APuU4Z/iLWZoVG5SAWTmWNbmWoM8Pgae/3dIzo9vAAVmxiMdn7GVh1UX
	hjci5uMMxzApQLVbSbDIemtJ0o8e924jCCC7aN5ha73OoruePYo4K7e4I9O5fZ5dyFPA9nLchyW
	FFMWduIZKbAJD5fhaGYKmnwXbT6jvQIBv3kTdp2wcCjPiVllIPccrj4hVfOhGZ6Qjjw==
X-Gm-Gg: AZFdTZe5/4AxrWoDevyOGv92CN05A5cljhyQyPeIMnFPmNtb3JDHgSSglYR2DnS1YRk
	e6OOGxhLH0wUonOr/OWoz5rSfq2ctSygp5EIWilOAaLCcGeV7PlPf6V41N4N3uT/Jf3jv9WjfZN
	RBQORT9AbIbgO3s0Ges+nwC7YGJZ3bGCZgdd94yN838UxdF2V3Wex2IHgzx2hZAeCSJ4t9OPYby
	hmD/HpDLnt6qekNbh5sH9ISWq80KNCWJp9geZ9lhBSPFTAVp/goSbGS5jD8fdqaYe/eN9x6ZB9r
	3P5e2I3JSS2odgg6QP4bAr1sEvYV8twdhu6/85WkghFnhg1VyZ0Mw4qfDn2h6Zywv+AI0Hs+xu9
	/HJNI+oORehB1ko2a2Mcja046LZZqXjkHMoJgiZd/qvfDCSP/QiLYK3vMbRTKFRIG
X-Received: by 2002:a05:620a:454c:b0:93e:c12c:fbcd with SMTP id
 af79cd13be357-949bac7665amr5789568485a.73.1796073823577;
        Mon, 30 Nov 2026 13:23:43 -0800 (PST)
X-Received: by 2002:a05:620a:454c:b0:93e:c12c:fbcd with SMTP id
 af79cd13be357-949bac7665amr5789564085a.73.1796073823064;
        Mon, 30 Nov 2026 13:23:43 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:42 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>,
 Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        kernel test robot <lkp@intel.com>
Subject: [PATCH v3 18/24] ASoC: qcom: audioreach: add live speaker temperature
 (T0) readback
Date: Mon, 30 Nov 2026 21:22:52 +0000
Message-ID: <20261130212258.7376-19-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: UAbjM4LseMDjfHjapJ6awS6SSkkrRJ4C
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX4OLp6N/4KEFh
 Ym32mIPvoFmbwKlotPyKcxFw3fTrMaQr8T28pULagOMUZF4yGfbEymb6PqVZJNHJNwyHwu8j1em
 SHl0FtX1NIdNTpxORpMivlIurYbs8L/jDqoRo1tI0yhIVhgc566soc9X0SgKTDmevNMv2j9HQIn
 /OSCK6ua2/ED98m0mx30S/AkRv9ANYJPAA6a8uZWFo0RZ7n2L/4pAMMbbv21fW2/2gaOe3v8xWx
 NDxXJ/trkN0LEKkG+jegw8N/GPtiFzbZqd4tUGW74Zfgzl6pU0QRyV9X4XU2jtharBBLRFou4eZ
 +1CkpYk7crJpTsRwS6Tfbht4Djbmk8YQ3gy5mWuVAA6zf4eT2RkYN8SMUcDKd47kJO+A4aj27XR
 lLYecLOkJizO2sXVZt4LPjuNCuyhYE8lfLB1RnEe++Cm+HARrElq0L63RnUVBMBNeSSj5QBIGra
 i43at2RlvfjPQOhr2sg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX5Q4b8ogIwpeu
 YDdMJkZPelqcrl5WCckU/l6zMVOJPdfFouag1PdB9olkqO9UuyhIzk7CuFIkh9kVrez2ZAXYZfn
 MLkdeXPUNPcCFyfOGQ3Qk67GAQCW/Uw=
X-Proofpoint-GUID: UAbjM4LseMDjfHjapJ6awS6SSkkrRJ4C
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0de960 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=jt9GbcDmORiCJNAdx5sA:9
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 3FYUEYO5YYHZ3ZRTL45B2GNKM7XUOCQD
X-Message-ID-Hash: 3FYUEYO5YYHZ3ZRTL45B2GNKM7XUOCQD
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:34:53 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/3FYUEYO5YYHZ3ZRTL45B2GNKM7XUOCQD/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

A calibration needs each speaker's die temperature when R0 is measured,
so that the R0/T0 pair given back to the DSP is consistent.

Let the machine driver register the speakers' thermal zones in VI
channel order with audioreach_sp_register_speaker_map(), and expose
their temperatures in Q6 format as a read-only "Speaker Protection T0"
control. Record T0 with R0 when a calibration completes. A slot that
cannot be read reports 0.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/202611231947.lq10qE2P-lkp@intel.com/
---
 sound/soc/qcom/qdsp6/audioreach.c | 66 ++++++++++++++++++++++++++++++-
 sound/soc/qcom/qdsp6/audioreach.h |  5 +++
 sound/soc/qcom/qdsp6/q6apm-dai.c  |  7 ++++
 sound/soc/qcom/qdsp6/topology.c   | 41 +++++++++++++++++++
 4 files changed, 117 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 97d8585a287b..789f9fc3c979 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2,9 +2,11 @@
 // Copyright (c) 2020, Linaro Limited
 
 #include <linux/kernel.h>
+#include <linux/math64.h>
 #include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/apr.h>
+#include <linux/thermal.h>
 #include <linux/workqueue.h>
 #include <sound/soc.h>
 #include <sound/soc-dai.h>
@@ -44,6 +46,13 @@ struct sp_vi_r0t0_cfg {
 static struct sp_vi_r0t0_cfg sp_vi_r0t0_cfg;
 static DEFINE_MUTEX(sp_vi_r0t0_cfg_lock);
 
+/* Speakers' thermal zones in VI channel order, set by the machine driver */
+static struct {
+	struct thermal_zone_device	*tz[MAX_SP_VI_SPEAKERS];
+	unsigned int			 num;
+} sp_speaker_map;
+static DEFINE_MUTEX(sp_speaker_map_lock);
+
 /* SubGraph Config */
 struct apm_sub_graph_data {
 	struct apm_sub_graph_cfg sub_graph_cfg;
@@ -1605,6 +1614,50 @@ void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count)
 	}
 }
 
+int audioreach_sp_register_speaker_map(struct thermal_zone_device * const *tzs,
+				       unsigned int num)
+{
+	unsigned int i;
+
+	if (num > MAX_SP_VI_SPEAKERS)
+		return -EINVAL;
+
+	guard(mutex)(&sp_speaker_map_lock);
+
+	for (i = 0; i < num; i++)
+		sp_speaker_map.tz[i] = tzs[i];
+	for (; i < MAX_SP_VI_SPEAKERS; i++)
+		sp_speaker_map.tz[i] = NULL;
+	sp_speaker_map.num = num;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(audioreach_sp_register_speaker_map);
+
+/* Read each speaker's T0 in Q6 (degC * 64), 0 if its zone cannot be read */
+int audioreach_get_sp_vi_t0(long *vals, unsigned int count)
+{
+	unsigned int i, n;
+
+	guard(mutex)(&sp_speaker_map_lock);
+
+	n = min(count, sp_speaker_map.num);
+	for (i = 0; i < n; i++) {
+		int mdeg;
+
+		if (sp_speaker_map.tz[i] &&
+		    !thermal_zone_get_temp(sp_speaker_map.tz[i], &mdeg))
+			vals[i] = div_s64((s64)mdeg * 64, 1000);
+		else
+			vals[i] = 0;
+	}
+	for (; i < count; i++)
+		vals[i] = 0;
+
+	return n;
+}
+EXPORT_SYMBOL_GPL(audioreach_get_sp_vi_t0);
+
 int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count)
 {
 	struct sp_vi_r0t0_cfg new = {};
@@ -1670,6 +1723,7 @@ void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch)
 {
+	long t0_live[MAX_SP_VI_SPEAKERS];
 	bool decisive = true;
 	bool success = true;
 	unsigned int i;
@@ -1730,12 +1784,20 @@ void audioreach_vi_calibration_event(struct device *dev,
 			 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
 	}
 
-	/* Only a run where every speaker succeeded gives a usable R0/T0 set */
+	/*
+	 * Only a run where every speaker succeeded gives a usable R0/T0 set.
+	 * The DSP reports only R0, so pair it with the speakers' last T0
+	 * reading; a zone that cannot be read gives T0 = 0.
+	 */
 	if (success) {
+		audioreach_get_sp_vi_t0(t0_live, num_ch);
+
 		guard(mutex)(&sp_vi_r0t0_cfg_lock);
 		sp_vi_r0t0_cfg.num_ch = num_ch;
-		for (i = 0; i < num_ch; i++)
+		for (i = 0; i < num_ch; i++) {
 			sp_vi_r0t0_cfg.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+			sp_vi_r0t0_cfg.t0_cali_q6[i] = (s16)t0_live[i];
+		}
 	}
 
 	dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 713bf3ba5b6f..fb3f2f61e2b1 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -8,6 +8,7 @@
 #include <sound/soc.h>
 struct q6apm;
 struct q6apm_graph;
+struct thermal_zone_device;
 
 /* Module IDs */
 #define MODULE_ID_WR_SHARED_MEM_EP	0x07001000
@@ -1137,6 +1138,10 @@ u32 audioreach_get_sp_operation_mode(void);
 int audioreach_trigger_sp_calibration(void);
 void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count);
 int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count);
+int audioreach_sp_register_speaker_map(struct thermal_zone_device * const *tzs,
+				       unsigned int num);
+int audioreach_get_sp_vi_t0(long *vals, unsigned int count);
+int audioreach_add_sp_telemetry_controls(struct snd_soc_component *component);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index 09d10b005e64..731828fa7d95 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -20,6 +20,7 @@
 #include <sound/soc-dapm.h>
 #include <asm/div64.h>
 #include <asm/dma.h>
+#include "audioreach.h"
 #include "q6apm.h"
 
 #define DRV_NAME "q6apm-dai"
@@ -1322,8 +1323,14 @@ static const struct snd_compress_ops q6apm_dai_compress_ops = {
 	.copy		= q6apm_compr_copy,
 };
 
+static int q6apm_dai_component_probe(struct snd_soc_component *component)
+{
+	return audioreach_add_sp_telemetry_controls(component);
+}
+
 static const struct snd_soc_component_driver q6apm_fe_dai_component = {
 	.name		= DRV_NAME,
+	.probe		= q6apm_dai_component_probe,
 	.open		= q6apm_dai_open,
 	.close		= q6apm_dai_close,
 	.prepare	= q6apm_dai_prepare,
diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topology.c
index c07a27bdd3a2..0e28c68c735d 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1527,6 +1527,47 @@ static int audioreach_put_sp_r0t0(struct snd_kcontrol *kcontrol,
 	return 1;
 }
 
+/* Live T0 per speaker in Q6 (degC * 64), 0 if it cannot be read */
+static int audioreach_info_sp_t0(struct snd_kcontrol *kcontrol,
+				 struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	uinfo->count = MAX_SP_VI_SPEAKERS;
+	uinfo->value.integer.min = S32_MIN;
+	uinfo->value.integer.max = S32_MAX;
+
+	return 0;
+}
+
+static int audioreach_get_sp_t0(struct snd_kcontrol *kcontrol,
+				struct snd_ctl_elem_value *ucontrol)
+{
+	audioreach_get_sp_vi_t0(ucontrol->value.integer.value,
+				MAX_SP_VI_SPEAKERS);
+
+	return 0;
+}
+
+static const struct snd_kcontrol_new audioreach_sp_telemetry_controls[] = {
+	{
+		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name	= "Speaker Protection T0",
+		.access	= SNDRV_CTL_ELEM_ACCESS_READ |
+			  SNDRV_CTL_ELEM_ACCESS_VOLATILE,
+		.info	= audioreach_info_sp_t0,
+		.get	= audioreach_get_sp_t0,
+	},
+};
+
+/* Kept apart from the topology SP controls, so FEs have them without it */
+int audioreach_add_sp_telemetry_controls(struct snd_soc_component *component)
+{
+	return snd_soc_add_component_controls(component,
+					      audioreach_sp_telemetry_controls,
+					      ARRAY_SIZE(audioreach_sp_telemetry_controls));
+}
+EXPORT_SYMBOL_GPL(audioreach_add_sp_telemetry_controls);
+
 static int audioreach_control_load_mix(struct snd_soc_component *scomp,
 				       struct snd_ar_control *scontrol,
 				       struct snd_kcontrol_new *kc,
-- 
2.53.0

