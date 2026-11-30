Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A82B606A327
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=X+TA7zGl;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZ5IcVPi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ax5Ge5sS
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id CA77160351;
	Wed,  2 Dec 2026 11:44:39 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz CA77160351
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208289;
	bh=zLxIbEe9jjPd8rToJX0KzjlGIoa1Zp7vt1ukvDwCMws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=X+TA7zGlmkpEvVkxwNGGyu16QD/fSVd2PBPorAYu9gzSzUULy9Jd/vEN9sowbDQTL
	 2fDhP95Z1jzlCXZZTDeWTYkqp6338B5eXr0AUY2QYnWh3tILLOf63guKH+ux9wwty4
	 hJMBaQmY6/82DJzilTByUIexU511aG6RjFx1uqBk=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C6FBBF89903; Wed,  2 Dec 2026 11:35:59 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 19943F8069C;
	Wed,  2 Dec 2026 11:35:59 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 29786F80557; Mon, 30 Nov 2026 22:23:24 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796073803;
	b=Q9WIAACKLJYNrTmWRb5GvgZyzdLeB5S9mFLxISK/vHBTdJD2Byvcc7aVKrOJDPeO+JRo
	 10FahX6S495Kbsdx5KtjaGt7SR7bhySwcuZsWQPzRUbsU4ii6bGzRiCX8/6shIe8MmO7D
	 fP+0sGA5wm3DIQQU/ZYd5CTLB+qjwT3Ddn7KxRJJKJapJ2vaGCa6xm2X+eDdEbfy8UA5o
	 U8x4O6uGU7jZ1wQkLWjZdyrUeWokVaFx4M1p5ohvviNt04+lKzGZoOSV/E5/kpJ5RP3v6
	 O0sLIWey3Q+5CYw0CJVmU9/MpeBosgUt43vBucAkCkAcgYEUAKPra9eUy/7N8lND3RQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796073803;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=zLxIbEe9jjPd8rToJX0KzjlGIoa1Zp7vt1ukvDwCMws=;
	b=CR93F37Gq3EONaiA57OYGj1/Vvu1yw/lz+gJ2TaZtmoTMUAqE632ZGWLR+3foEPcGSNv
	 pFR5HYX/8sUgGQq9q4BMgJ6ML89a0biu/XAn+BG3PHv+kavFccDdH+E5O3wx/mnuHqVQY
	 ugWAdqmTpEw2wtlUiaAPRS3/jc8kGImrmiaDitFYsRkOeBlFUTnneG0j9y280vmIePPe2
	 yLofFjz0z++A/garq4RSrFtai6EKnVf0KAyALGM/EiftCltrE6Ncq03C0J4KV2c0CqYlg
	 +k/hlwGYXILT0dqZKt+cL84sIu4RiKbVjWthUTvGbBGr3vn3P47PRhUAnRqyBGxTrBA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=EZ5IcVPi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Ax5Ge5sS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id D8CF3F8021D
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:23:21 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D8CF3F8021D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=EZ5IcVPi;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Ax5Ge5sS
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKwPqw3812004
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sdHfAwVsSM3
	RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=; b=EZ5IcVPimevlvxqcwt6YwtGNH/k
	92kFHYmThNOc1+xZet1CQ0+ZOlMDOs1y6kGmqKX4SUzwesGDrBsRInmLPdP5pAx5
	q4sYhhbY4YD9Qv8uibATmPKcREh4n6xFT0/N58mOsP8kOI1Nc5f+xS2d4C67yNhd
	SVGc0bEQbY5FJ4WOm95eop5UTaLQuoSNnkSpz7CFYb7zxT+AUfK5ynrURCe1gX4J
	EgwlX2FYiFnPw5bhyPVtjZaOvCEvjkOEoVP11juLsLYKF4fuLuif952PX+ZPrsla
	w2Zi7+DM7FcLR8q3UeJKXhAoi0zrWFt2Zjyncf/zWKF2yjVgGcenvUVfarw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbg2hp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:19 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55ba5fccc4aso106049621cf.2
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 13:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073799; x=1796678599;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=Ax5Ge5sS1T+ZWbrs1kOK2fh2IGhEvXZiUEh5eOEUXsvlen4uhe0tA6WhzkToXHx4UN
         HEEJ6Q1o5Rt2JsVKH5/4pNEDQq+anMYGPHPKD2nlj1oDFJiN6XK/AcEBEFkdDlMdSv8M
         vLEbymGXkqVpUtp+VqslWNB3eMlkhgZ+GzFc51mjX1zgcfFRZ/2UECE7tS6zATZq6G9T
         unUDHxSc33cymXLFBMKwginYfmjaFHalCEPUoRIvPzYUWxJb1rmvRI3PEjRNiHnHDuEF
         XfCfs4nMp3z2IOyQoHxr6/ZN+ydQm8rBscvIIEvTclBcEh7jBg2/EZQmfa5C2tkVa7pn
         mLGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073799; x=1796678599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=yMXl3P8l5jmWrYAneig+m3zl/gP0Mic5mB1tPQONfnYD2vKqNK9dYqh71yDxA2cqJc
         mp7w3xqiZUIUYYo4tqUVRZfISR5n607MCTpxRLHUkJspB8V06nIVE9T3Lk9vNuOakCR1
         WvizUyItDUpaZ8CmwYBnCm+QZ+d4QcbuvQ5q0EVB8pL2/fKRzvoMGJo0Rm+S0GFqJ7v4
         0Cj1uZd+v05dlzaS1n/Fb71M9FGSq65Fl6yhAVMgK5PEhZnb79raya5JUu/Bn2zjWfc4
         8CG9dM0Z5/RRsyfvYhp0AHwWDbA/4EFLI6POPop94WGR2MvBaVdAcaDYFja+9wb0wQHL
         I70w==
X-Forwarded-Encrypted: i=1;
 AL+hErHc9thaLIm/fG3ijusGrf4rcUiPnn8AjEhxdVpRWzpLluOV5379n1a3cfZo1eou5xH1xsq+Ge3TbVgP@alsa-project.org
X-Gm-Message-State: APuU4Z+Blbt0Rb1vf77H7IFH5SVGE+Lqc6yPeuw133hBPwjlaapr5nQL
	J95pIizdLVfeyzugijgyJLWfDUHrNcYu8h3mfV6WOG24VWvQw38NQlY46G0Eeu297LTygRPWMuC
	JyiQuqD1vcbBSbKxaDAnG3H0gOkCcOppYj45LtK9oYQnsiUqIq5eSKJnsw9wFev6nlw==
X-Gm-Gg: AZFdTZfb172Ez00JmuDMq10cHpzbr03Ik8yL3E6QBrG9oxQ82iE+WSnsicTn+615bNW
	eimWhJ6NEe3kGy6DFSPCwHJiOOz/YBx/zCVInBYNNt4cCmCyf/Ubit4ML3n4rL66hpiGnNV1JFe
	VaGIMR524v04jDAUodBHrSWwRrBhP2TzrmJBE6Wriq45Oha2A6pJQqIrwwzRgIdxgNaOaPisYf7
	96yvEOt4aVdpz8Vvk1/VdKLi+IKqhMl4FLgwhZ/WlxDqQrP6EoHMRKvCC6BvDyW9zEoYACB0tBB
	TFoAGuHNDVKG7g7Kiw5dPKaTDiRwhvNK8CsbkkStb28ffsxVTLtwnKt3niyQDuWPSPDU0a0wHRw
	GjcUwe/5YXZB0W1iUAYhKCTdhT9rHTAM/tMtP5DMKUtfgHUrzbzA/uB1tUe33fHZP
X-Received: by 2002:a05:620a:450e:b0:947:b201:fadb with SMTP id
 af79cd13be357-949ba9b7434mr6818083585a.29.1796073798725;
        Mon, 30 Nov 2026 13:23:18 -0800 (PST)
X-Received: by 2002:a05:620a:450e:b0:947:b201:fadb with SMTP id
 af79cd13be357-949ba9b7434mr6818079285a.29.1796073798275;
        Mon, 30 Nov 2026 13:23:18 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:17 -0800 (PST)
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
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: [PATCH v3 05/24] ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI
 cell
Date: Mon, 30 Nov 2026 21:22:39 +0000
Message-ID: <20261130212258.7376-6-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0de947 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=kSI3p4Jxhxt2vPjtXf4A:9 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX1dnmOv+jBF5X
 AYHSdeuvAzuBWdkxgZ99QBlnM129xTc4hjOZPkcZ9lZ1COtnWGssgAn8ZGz0pOlxxV/AIl/RqPr
 m91JcYAIe/oRJhBPcT1fJfBR8WiFJ/w=
X-Proofpoint-GUID: lA1VkaOW2dGDWRWts-K-B6_75aKr7u1f
X-Proofpoint-ORIG-GUID: lA1VkaOW2dGDWRWts-K-B6_75aKr7u1f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX4p0WyvHpB954
 z/zmpdrjCMMbXTyzs47u4ZW7Pmbzxv+9djiIMkyfFKCFKXJbT+qeH/n9gyB1Nt1r3jQ6PEa34cv
 w6nQRoPODmVcZRLJFqxwFnYc5wawTcLYPawGFqsM2P9KjrGKpSAnLhkWDYpOwLYfRU7FkqZ2a0B
 jfiqro/DunezB5C7Qmxxu7NtlfljVTQhvea+iZ0XTxQIqu7qwPwAl2Wh3fHU+RMmxpd51Uf/5f6
 zTOqtgTSF+ODLYa7Qj7HfbvJaVwrERBlulLW1yTcQsvsSRue3o9AjnpQLDwgtmSkg+H2Wwx3Abi
 oOXNEpLiEKAefUd7A9eypFe7VhSYeD/FwkebEJRz+C8IT1O8405N0q/cg3DBMR1kXanl7vadpyC
 2lfsRfNXQjTX7dr+DfYYCM2Pd1uv5AGK56QUN9I92MXhaTgAsUSL+RKGuW9jB59GdLDonh0C6l/
 RqZr7w3+GdKFoVr46bg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: LRCQDOSWLRDYWBWUTNKHW3MWRFO7SG72
X-Message-ID-Hash: LRCQDOSWLRDYWBWUTNKHW3MWRFO7SG72
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:33:48 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/LRCQDOSWLRDYWBWUTNKHW3MWRFO7SG72/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The codec now has a VI sense capture DAI next to the playback DAI, so
boards which wire up speaker protection need to address them separately.
Allow '#sound-dai-cells' to be 1 for those, keeping 0 valid for the
boards which only use playback.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
index 866c5e780fb0..42ae6d60a874 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
@@ -41,7 +41,10 @@ properties:
     maxItems: 6
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
   vdd-1p8-supply: true
   vdd-io-supply: true
-- 
2.53.0

