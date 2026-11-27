Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C8F606A33B
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=lz8ToTc/;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZawSbKF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YfX6RAxc
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id CB3B7603AB;
	Wed,  2 Dec 2026 11:36:52 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz CB3B7603AB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207822;
	bh=wDZ9qBVDBL4XS+4ytJs41wRU3L9ep0AavtBhksUPhoQ=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=lz8ToTc/Sx6yycyJIuGITiDoNUouq5iQqH6r9YdlQ0/tOqCk4C9JvF/B7XKPvS62F
	 8fmkwObboFdtWJXVRvcBYPHFJWWlsbwqcd2JXDAl2Py4T3WEjW08J2czyyHrU9eFGy
	 XM21X5e+cze6mGDUz59bQKECDQbpIg/Xvu8+Vt6g=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C7823F896B6; Wed,  2 Dec 2026 11:32:42 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 3367AF896CE;
	Wed,  2 Dec 2026 11:32:42 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1DAFBF805E2; Fri, 27 Nov 2026 16:55:48 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795794941;
	b=Vg95Pk821ZCx9XvpBq6qKnsfEBTd80vqqoXMcLr3eY8wss/yqdby6r9I8QXdoIMOkS6Z
	 T1vozmzI+2mLQ3B5Qpf+7XctyjVqaxU6YSZ0LIaHevmQVELCGD3b8h0ntauzMa7zxVdjW
	 UQbHC7Do5h1ocpGkUPJLGrmNrmyqZwqw1J2XHOhK85mteg6SH/A2Ug7V5YGtp9dDXP1uD
	 WmWLWfhCT4M+3IM0Ut9MOi8PtlJWwU5rhLpa6fYl70BufS1T/hyZOq3sm4HAn7i8FZLW+
	 RENQLNWXn0BrcD+SHIOaVb6ypo8rEDnCBEE4gxAYxvSMtEWjzxUv7T9pQVUvlpqge1w==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795794941;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=wDZ9qBVDBL4XS+4ytJs41wRU3L9ep0AavtBhksUPhoQ=;
	b=MiLiwcNIr5J0iIpMcu4rC9McPu7COmnuadOhUj7Tz3xYkIkHFG1ATVdud1JyRVpIQEw/
	 amA8bw9HZWM3HUpQn+iQ60zrt+RJL3GFu4sd//kmiekhgMIjR4lBJ1gMjWGtKeRZGP+cR
	 alVNNBl+wxaI0sJbof+m6mWczzFQdWQpjVs5BRbYBl8eu6sMqwLRn1ZcRvifbUiD5tGih
	 IXcshrSbOS/q3ZB5sKsGPxNHqlEqG/AT8PLnt3LTWppvvxSdrZPu8lHGc5eNpDnVvgfzT
	 C5hrJK8Omv4ub4DEOfK9ucdzbmD/w1Do2UTp/C0kpLSdlU/MHlzbFlGrhpvkYXdE6UA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=jZawSbKF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=YfX6RAxc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id D5FCCF8024C
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 16:55:38 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D5FCCF8024C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=jZawSbKF;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=YfX6RAxc
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6ARFp2Hn2617453
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 15:55:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=xVU1rANS7TfJLD8ub6n90SmfGXHzQKgbOew
	XRdZKvjs=; b=jZawSbKFspy/b3PpUj82sjpe6+p0rjAnP0sALoMHJ65gMgRvJ2r
	D/IOwEfootPLOLpQHvfDKXhn8ARyo4Rk2NNARrVaCsV9hlkLhEPC+Oc2fUvB6vQ6
	o+/AMdUvvi7d+SwsOnVyEqANg52EEB1BvHyza1ppkTG/3LTpS2WRfxlVxh+aSrAe
	lPKUV+oVc5zxAH1Z1Z1CqLkN4CIBlGrDh2MJZI5gBba2t7wba+8uzELT19+3G1IS
	PjcwcsKx3wjW7T2J/RR8XE/KveVeFYWGfjmzvanRKHIPDnxJGmvULLAgMMwdomv6
	1O0npLzgOrud/j2DipDQUSsFMD3NRzV9jDg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j6u4hurat-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 15:55:35 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-921052e3e92so137628686d6.1
        for <alsa-devel@alsa-project.org>;
 Fri, 27 Nov 2026 07:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795794934; x=1796399734;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xVU1rANS7TfJLD8ub6n90SmfGXHzQKgbOewXRdZKvjs=;
        b=YfX6RAxcqh9VzsVbrM8Jkp0OM22lRemjINxOPvwX8IhLLUxKJMKmQtbbIJmzZx08uP
         UWLACV52DXubuk24F+AxL+MMW1ChX438Hy6b9Xsyt4Ng0V66AV23mCr4L/kmKR5e6yB2
         K3N9C8G0Dzi7ncIM+UEwIMEt4c5niRirzzGi5IB12z3d/Zu9orylNuHFCl//UVAeg3lq
         CA3X+UECjZ5ZLtsqtIv4s0F62JpMtAOzoWFYtOOm/erCd6C6Iir910ixHzWNReeKodGC
         +z5DWY85U5QSyDKEV4mRCvYncNA5D5Qv/rr+JoQVxLbpPov+az8xJImP15Bl1r2faE8K
         EzEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795794934; x=1796399734;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xVU1rANS7TfJLD8ub6n90SmfGXHzQKgbOewXRdZKvjs=;
        b=p+WPE+rUs5XjWXHBQH2UGdJ/YMtuEK2H2kVn0NjuhTc+iAlxwQ9jSPtJ2PEdLKfvwq
         kz5VsPD91Kl3Ckgaa5KB4jn0GijjkSB02oVvxLXSLuuyJ/xvavjMQEVllhPtgPzBpp+A
         L3a022+WxEG5O3h+zAGIikhpTRptCIEPUswU/5CiIGF/hY4viYETfvrXelolLmPcVt7Z
         s6T1yRmBFO/TGBbQQGyz6ZdhJfAjbY8QMObjRFjYfaagPvCxqNm/bwZj6UhodKuchl6A
         yKv/W6owtGOJvCr2spB7ZwPNYuyXhNrZRrUczQ81DhZDShIJtHVQe3jgHVbtcAwd9beg
         ZmDg==
X-Forwarded-Encrypted: i=1;
 AL+hErEFX8t3yuPbl0VwlxANyJrpijcukmdVE1mzMDASMOYReYznQ1VylZIp2TeZpegRi7GpmwurzUr/otFO@alsa-project.org
X-Gm-Message-State: APuU4Z/kyncubTa87H1ntCJXc/8DHOa3XVMKVg6oULm0rzVfj/Nq6Ccy
	SA+WLoBt21oMRQhVXeh4HSqBRoD++pr9+rFYs/6hXH6sglfogWsQSUJ+bd5rJCFAz41WUBVpWne
	sJ5Q4NDqci/NkJLtF4l5zjRdCfh3/ssWGSkjXi4/3P9yK/JxSqv+vuuDVG9dtQ5TYWQ==
X-Gm-Gg: AZFdTZfr8o9Mo/U8HEcg5c+bSh8l19z94zA+6x/PNLqYM+aCtAu+xLRFWhPrz7IvpEV
	qIG1eNCHPTSfONRc1C2Q89dVWBXOKtDSwpU/RnhJOsyVf07vp4pYqlLeopbWtuJRnzvPyIkdFTb
	VAiLOuZYm2sN+GRN95Ipq9SqJtrfRrLW8R/rKvm4CqrAGYmrTPevXFVBoWfI/2Gq5yxNAhDi2Qh
	GW5bXob1vwyr+SDkkW/b6n9TPlbOtByRQBskxjMu9edM6gjWB0CljMxAKAjvGnHERRAZ2kyNzPX
	Pbo8rJn0TcjjRZSTa2E74UBdPSs334igUi4mAdnX3M+yegpL7bDk9c/SRYvRarfUZmPfUtvRWQo
	StY4mwWHx4jXDOD9zYSScQGJVi5y+GRL0l7l/iNlNhNV2UeeFhhAJ8By7CXLpbouM
X-Received: by 2002:a05:620a:404b:b0:949:7c8e:1824 with SMTP id
 af79cd13be357-949ba95e5c3mr4741553385a.14.1795794934492;
        Fri, 27 Nov 2026 07:55:34 -0800 (PST)
X-Received: by 2002:a05:620a:404b:b0:949:7c8e:1824 with SMTP id
 af79cd13be357-949ba95e5c3mr4741544885a.14.1795794933890;
        Fri, 27 Nov 2026 07:55:33 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf6804sm47272636f8f.10.2026.11.27.07.55.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 27 Nov 2026 07:55:33 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: andersson@kernel.org, konrad.dybcio@oss.qualcomm.com,
 abel.vesa@linaro.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v2 0/7] arm64: qcom: enable WCD9378 headset and DisplayPort
 audio on Glymur boards
Date: Fri, 27 Nov 2026 15:55:13 +0000
Message-ID: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI3MDA2MyBTYWx0ZWRfX61xFRZz1KdSz
 3zf9TCAVcJ6MvinXuibC6CJU9sO5Z2EqrvRo9q16q9nUttFMl/Fda7xPeg8GcnMr7kBnco/el7b
 /3vebED03q0LDhkf4dMvtUJpDCNhvho=
X-Proofpoint-GUID: aRZ5JxG7Ea0hnDrM_9JodjJUWxM-tXuU
X-Proofpoint-ORIG-GUID: aRZ5JxG7Ea0hnDrM_9JodjJUWxM-tXuU
X-Authority-Analysis: v=2.4 cv=M9fYuCws c=1 sm=1 tr=0 ts=6b09a7f7 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=H8Vl9kw8bzbrLTmWWJQA:9 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI3MDA2MyBTYWx0ZWRfX+QkNTdKZNhSz
 NXe6BrMUislwwnLrboBJ/8IEXL2DRtJFj1GFe7CBN5CsKPjMf1xj6QhmcruUmEjq3dAQBhFfFnj
 Gew//4bhCY1x25bcPXl15GIiV6pFcOBix6hyOC67FdpkltSxasfBWWRZrIY2cobYxCJPPijnmcF
 wdGxr+CDawKzY8MIviuByHXJ8bexBYXRngEw1K55jsLplAtA7o1oSikcf5EJBEhAQ6qvjJ0b7nC
 bYL4cCfSmnXfUb47rrBJBzHoP6qtBeRnHWuX9inwM71NFhM5olRqPXYa0+Dfllbynw7dNGGK3vK
 eVMizVRlbeVQhwa4zZMXYnaTmqnXElCKkZDLJWkGUaeyqUdNl358pT0cqtpdBElTyZFYSPB/lne
 ++mkVj0Ncez8M9/E+m8mQ0R7O0DjBvfsqS3nkjwFuqqIi32R+4nXoCl1uimdWJd+b/sPIg180JG
 oLC3njgYutc1aoZkWFg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-27_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611270063
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: Z6GO2Z42ELMSDKYMHFKQGRJ3AXEDJXMS
X-Message-ID-Hash: Z6GO2Z42ELMSDKYMHFKQGRJ3AXEDJXMS
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:32:02 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/Z6GO2Z42ELMSDKYMHFKQGRJ3AXEDJXMS/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Wire up the WCD9378 (Tambora) SDCA headset codec and the DisplayPort
audio DAI links on three Glymur boards: the reference CRD, the
Lenovo ThinkPad T14s Gen 7 (Mahua) and the ASUS Zenbook A16.

On all three boards swr2 is the SDCA primary and swr1 is a DATA-only
multi-master dependent (lanes 2/3); playback and capture run through
the LPASS RX/TX macros.  The WCD9378 SoundWire port-shaping arrays
live on the SoC swr2 node in glymur.dtsi since every Glymur-based
laptop uses the same codec wiring.

Dependencies:
 - SoundWire multi-master support and the WCD9378 SDCA codec are
   already in linux-next.
 - Glymur LPASS clock controllers (lpass_audiocc, lpasscc) and the
   LPASSCC reset-controller DT binding are posted separately and
   must be applied first:
   https://lore.kernel.org/all/20261125131757.1163466-1-srinivas.kandagatla@oss.qualcomm.com/

Changes in v2:
 - Drop the dt-bindings/clock/qcom,glymur-lpasscc.h include and use
   the raw reset indices (0) for swr1/swr2, so the series applies
   cleanly without the LPASS clock header in hand.
 - Rename wcd9378c unit-address codec@3,0 -> codec@0,3 on CRD, T14s
   and Zenbook to match reg = <0 3> (link-id, instance-id).
 - Reorder properties in the swr1/swr2 overrides and the wcd9378c
   node: standard properties before qcom,* vendor properties,
   pinctrl-0 before pinctrl-names.

Layout:
 1/7 adds the Glymur SoC-level LPASS glue (RX/TX macros, LPASS
     AUDIOCC and LPASSCC, swr1/swr2 controllers with the WCD9378
     port-shaping arrays).
 2/7 enables WCD9378 headset on Glymur CRD.
 3/7 enables WCD9378 headset on Mahua T14s.
 4/7 adds DP0/DP1 audio DAI links on Glymur CRD.
 5/7 enables WCD9378 headset on ASUS Zenbook A16.
 6/7 adds DP0/DP1/DP2 audio DAI links on ASUS Zenbook A16.
 7/7 turns on the SDCA class driver and the WCD9378 codec in the
     arm64 defconfig.

Tested on CRD, T14s and A16.

Srinivas Kandagatla (7):
  arm64: dts: qcom: glymur: add LPASS macros and RX/TX SoundWire
  arm64: dts: qcom: glymur-crd: enable WCD9378 headset codec
  arm64: dts: qcom: mahua-t14s: enable WCD9378 headset codec
  arm64: dts: qcom: glymur-crd: add DisplayPort audio DAI links
  arm64: dts: qcom: glymur-asus-zenbook-a16: enable WCD9378 headset
    codec
  arm64: dts: qcom: glymur-asus-zenbook-a16: add DisplayPort audio DAI
    links
  arm64: defconfig: enable SDCA class driver and WCD9378 codec

 .../qcom/glymur-asus-zenbook-a16-ux3607oa.dts | 139 +++++++++++++++++-
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi      | 116 ++++++++++++++-
 arch/arm64/boot/dts/qcom/glymur.dtsi          |  98 ++++++++++++
 .../mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   |  84 ++++++++++-
 arch/arm64/configs/defconfig                  |   3 +
 5 files changed, 437 insertions(+), 3 deletions(-)

-- 
2.53.0

