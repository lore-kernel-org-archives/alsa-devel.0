Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A636606A325
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=IpJ9nyHU;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WW5cN8+2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=beU8UqIi
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 152F5602E7;
	Wed,  2 Dec 2026 11:34:06 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 152F5602E7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207656;
	bh=QD2mTXbcK3ROL2PTBca/6cNjcUh4gqzDZk+fcQfWOG0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=IpJ9nyHUV2jB6YPRPzBB/xKyuQb4/EUwRygHABTQm46GuJV7pVaX5524gcfgyeWka
	 RTosz2tef19xgGERoqxLYL6UzK/2vEYvickceM2llZW1MUoBG4+TMPBs2mfy1mFr6+
	 YvaQNGcjt3eOjDLmHNlSs/8T112Y921OW3MAGJUw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DDFBCF8078F; Wed,  2 Dec 2026 11:31:49 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 1F669F8063B;
	Wed,  2 Dec 2026 11:31:49 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 299B9F8059F; Thu, 26 Nov 2026 19:38:29 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795718308;
	b=EMrV+W0GJKwdECt1xBvoJGJkwdJjF7BexEVBXtt/oYz0sSm+VWnTKisA9ZVgS+TQpFcG
	 mx4ksWgYMZbPW9tP5xo8BrwYOmKtRQUE0ermCKxEFBWbW9BwA9OvEyvdjVjhzgwDAbdXp
	 84L0BuM9GQtN+EippJ1ujXsTdy81Fa1PMNBsuA4w9lgiuJ7e/QUbvo2CoSzZh10FdVzEQ
	 QzkvRit75jfg0ZgyU4sUVAOcZs9iWmCCUxGCb3zs8qSmMPcA2nEqf9+/5jhevJ4fe5VNT
	 M4Sqw4cl2Pl0Os1dGiXD7cbwTxSGvzpd1kNAyX0zT9OtjAbi/2z4qApU0OxTe8ENotA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795718308;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=QD2mTXbcK3ROL2PTBca/6cNjcUh4gqzDZk+fcQfWOG0=;
	b=sO3B2ZlYzgjFW8OPm9OH0f2xglfYftmjrJ4bViV/9Q7sNxM4FpBPEGWd1U+eSOixdFsh
	 Fj7jC+QIV36PvWIpjlIlJfod0lVf2CCqF5EE2VgidBHwclS/abnxncMzFELISXMGi5lUa
	 +wcGsNn5oE589KCOs5A9vSHJoXadpjSSl8awIT+xDeaP+WgWe+kPbomhG6Z/CX//K/2y3
	 bLSCwSXL3XT3R25M7oSD7hJD96cBlGiMJqo0WzP1Wg70PyhiEIYQ2s9rjdJVh/bWU0hMn
	 qKzAjuCXDjxQPQ9AC0iUoO1/oVIl68VtpVJTjsMVsac7F4kU+onUDfPcrMUukASkfag==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=WW5cN8+2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=beU8UqIi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id C3091F800E4
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 19:38:26 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz C3091F800E4
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=WW5cN8+2;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=beU8UqIi
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AQFv2RM3852174
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 18:38:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=nH9UtRA+iyb
	2/vmAvJC8ZOQys0hsGZoyHduhbYNsrOE=; b=WW5cN8+2V2noCVEsOBkEE5TPXCh
	gTqFl2XcpTGncgwWJWlyGdcRs1G5/mmhUqkCaRlMFkj8pMJq/PLusOuMvxKdzgEm
	4zKw4r/5qo+qwYSDtDoskm3Vqe5tiIsRPQBxTZmV4whQizrAIQot8udq8kciREIH
	DEhwbTZJSYd+GEpYnCUX+kCAF1en799LPpx8B31lcAaRWtCteI3xAuD8mz07QUmb
	LUBfknojAU7TQrkAsMXj6SxX6DkBO47s+7QjHFjW/Hajcz5WNPvP7rOaHISku22+
	+8zVr60NUoK+R+fmSO0JQsq9jTJ2J/kAgaacdV3C1k9e0iFoOGtxJvprc2w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j6h7ga4m0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 18:38:25 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-949b0d322fcso1214615785a.2
        for <alsa-devel@alsa-project.org>;
 Thu, 26 Nov 2026 10:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795718304; x=1796323104;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nH9UtRA+iyb2/vmAvJC8ZOQys0hsGZoyHduhbYNsrOE=;
        b=beU8UqIiRSLImxDHjRJSmzMUJPBuGPyfdvHQMf7v/0DrOP0o9YFFucqDOKKl5tOwSQ
         2tGHKlGtTF2vUACROm+xQTlAKCv77oS7QKGnklbEIVIOflX6hktV/dGhdJnc8UbYGmyC
         ptxul3q+z2kPuvSoIEeZFIdLRHdmpUpR+BNyGrIuLMssV7T+mzxF/FuuepsjsJeF9qMK
         jMZHp7NRRhf4sUVHWyTXrQzfx/lGevdYxUmWzgLxLxnFTaeuBLtvPtaQKoKcIxRrE/ac
         hD1RLz/u+xqtRXpgvK0LDnMsJJ3sNAzr8rlvE/LnfV41qnVTjIKRVbz1pgWy48FBjS4g
         oXqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795718304; x=1796323104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nH9UtRA+iyb2/vmAvJC8ZOQys0hsGZoyHduhbYNsrOE=;
        b=YJ/HrCXMyZolC6cJCVZtb7HR0QRZpjQAxzJZ4oe7gUOm1rMDF+FzZ5Cba9olbF7rfd
         eHHDABn2JD7S4D6MENKHwr1yxgUc4MiPN2do9Mo3goRz9XLjbkdsa8RKJfmxcdsIx4jm
         1u2Dv4MTIIdEpHvNPTr5UYsQ9mfW9GuYwbI3d9uvAtXCvwURJBi/rESMAhkg4CsqHbcO
         4NeKce2SPsaM8rVXsnTrKX/cmq+vkzoMIb81z6qma8M99uqh50TCdOdkYuvB1mbbmnyT
         ON3KyDJC1AOm4XnkQZSPdFhXTTtDk5gZVdSOMX28D3YTUzg5pe2ee8pzVBCQ5NcPJkXV
         ulZA==
X-Forwarded-Encrypted: i=1;
 AL+hErGZwq807q6L0Jfhxe+q7qPcU6Y0/5HgIu/UC4j96oM7yUlz+YX+rBdbrN78cOUcPwXB+/VaLBcoJNsI@alsa-project.org
X-Gm-Message-State: APuU4Z/8KOV9eovWQtabQd00RvG+CmVUDsNV8Xi4k8jUn67SquiGF5ZD
	p/77Ku2nNmVcE0wYPz1mv4zXhc6M2s5lQBtCmDeoQ55PNH8Rz7WA+2vP7fHn0khDZv3hSdp9rgj
	d9z96L39pMfvI2KPyycFGlZ1/KO3ZlGfat4iuf3aL99/FFUyyxOJAGYkFpkB32NhaHg==
X-Gm-Gg: AZFdTZfCJClYaM7DfJlmxNuWNMYyUuiD3A1PgLwv4BhNIfv6VqdPeIu5iASZZ+uwW+8
	ReN/Rec1qoAaNT4OscPHDXJM23S52y3/vmkKLI34tksQjZk95FDyZXbx33+qV0zwGzd6JASEUx8
	O64Hx0fGPsRj0dvmPr++U5l0A8puZKmu3kriDtp89XguWq+r64izoIAbUfSxjAxGungMM2gLxE5
	kcWH7OPmFBdrwcgWXdZxCoqZDlEayzf/Yd0TpbwqhKi3kSEPzJz8rMUYTIM2925cAqX1/mRm05r
	T3o2acQ26DQeqrt/OL8uQzz36xNhTUTDRxa2lkxOMihCxlXTkpcgh3Vas43586y5o/Xy0gZ076l
	52z3E00Ij/PkRl7qPi+v3U0HR/jlbz+b7QPS3LnS7Kqjsc6SEicI27Y7BYboYek+O
X-Received: by 2002:a05:620a:1b81:b0:949:6a66:66dd with SMTP id
 af79cd13be357-949ba96e873mr4223073485a.21.1795718304576;
        Thu, 26 Nov 2026 10:38:24 -0800 (PST)
X-Received: by 2002:a05:620a:1b81:b0:949:6a66:66dd with SMTP id
 af79cd13be357-949ba96e873mr4223069685a.21.1795718304127;
        Thu, 26 Nov 2026 10:38:24 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb895f7bc1sm239659035e9.3.2026.11.26.10.38.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 26 Nov 2026 10:38:23 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: andersson@kernel.org, konrad.dybcio@oss.qualcomm.com,
 abel.vesa@linaro.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH 4/7] arm64: dts: qcom: glymur-crd: add DisplayPort audio DAI
 links
Date: Thu, 26 Nov 2026 18:38:03 +0000
Message-ID: <20261126183806.172485-5-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: O2xxNmEyguwS19jooQU1rQyPJtsciB5T
X-Proofpoint-GUID: O2xxNmEyguwS19jooQU1rQyPJtsciB5T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI2MDA3MyBTYWx0ZWRfX5imAyYtLJOkQ
 JnYfUATRDd1mm9VFuHVb2BuT/G5roUc/jgYqkV8e+64QXm6VdA+EFMkLHP9RbvtG76tkvsNWrPa
 JYH8n2vzs4VjqMJFr9Tfx8+AgwCFewhvF5fgfYZJ5sNlw2I17Lkapcl6W0ZkhcSW08x3zgfOPj9
 Gy19ONxo2lmgF1oZ2IHlQ3Ot5g/c/0E64hHmpNDSzNnoZia/TYlnvvqxYCb7f5XjmMVErZ/b5JO
 6zX7pBsfZz7rpvtTf+/TgxInJYHLlgscIttHZGdrwHSIJpbIxgEpPguOAKq3Jh1FuHGiOFP8plJ
 kpkHAnbSCzF6Glgt4sZSRytdLneQtvQzuelKtD/Se728ukoBc77v08LPXpE4ZmKW78bkRM+Pwmj
 wNHIV+A0N78Q+AvsdQjDoiHjS9ikkEUdq/DJypOsHZuVvHzvZxLEW4a9SNuSTUpd6PEZYABCDfv
 UYJqXMAB41ludGskCBA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI2MDA3MyBTYWx0ZWRfX3N4WRMnakg4N
 jeupWh3eE4UjiODNDC0bT+EMNBXSV7y2mEV+D7Vl36c2M71Vr+BioYx5HMLn9Nzi3HLoMzspVMo
 CSt0pXZsVLIOZ4VZcgdsdl7/3/vQ5jA=
X-Authority-Analysis: v=2.4 cv=L4GI0OT8 c=1 sm=1 tr=0 ts=6b087ca1 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=7VYxjO81rbqYX6bM38wA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-26_04,2026-11-26_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0
 clxscore=1015 spamscore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611260073
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 3BBVQZPISC4CRKEMGTTA6BNCDWBKIFHU
X-Message-ID-Hash: 3BBVQZPISC4CRKEMGTTA6BNCDWBKIFHU
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:30:56 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/3BBVQZPISC4CRKEMGTTA6BNCDWBKIFHU/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Enable DisplayPort0 and DisplayPort1 playback DAIs on Glymur CRD,
matching how Mahua T14s already exposes DP audio.  DP2 is not wired
on CRD; DP3 is the eDP panel and does not carry audio.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 32 ++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index be0a2cf10f54..5428c6a45ad0 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -298,6 +298,38 @@ platform {
 			};
 		};
 
+		displayport-0-dai-link {
+			link-name = "DisplayPort0 Playback";
+
+			cpu {
+				sound-dai = <&q6apmbedai DISPLAY_PORT_RX_0>;
+			};
+
+			codec {
+				sound-dai = <&mdss_dp0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		displayport-1-dai-link {
+			link-name = "DisplayPort1 Playback";
+
+			cpu {
+				sound-dai = <&q6apmbedai DISPLAY_PORT_RX_1>;
+			};
+
+			codec {
+				sound-dai = <&mdss_dp1>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
 		va-dai-link {
 			link-name = "VA Capture";
 
-- 
2.53.0

