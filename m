Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0F4606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=t2+HWzdA;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fv4VTkli;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SCh8WIA/
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 14986602D2;
	Wed,  2 Dec 2026 11:33:13 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 14986602D2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207603;
	bh=4QEfvBgI6q/TcmOfmdSbS579o2/RlaSdlWKUL5oeRHg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=t2+HWzdAgHtdo+S/bYWo3CB3QG0FQOQr0iTb1et7N24WXyBA427K7ix+S2gFai8oY
	 vT889GqTWNZEdVoZ9Lez3M6frMZ7dn3C/a/UEGQ3l53sS/qzxQkef9yibINklCIzyI
	 vok7CO7n5HiLLP0x1mgvYebbibh3ngmoziSneWMQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 18B7BF806F8; Wed,  2 Dec 2026 11:31:28 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id D5F33F806F1;
	Wed,  2 Dec 2026 11:31:27 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 42A94F80527; Thu, 26 Nov 2026 19:38:25 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795718303;
	b=QD4y+9Tz6+dVYRiiNA71X/YAe8vpZcuT3qzjgsdKpqV4oEWRtGCD994zSb7z6/S0eBJM
	 mkxyNW09KRQ8X9Hc4kfYukV1zdZSFWPUaNu8Dj3ITq2IJ/8b1p2atsbsWgHwR5tMNy+Ld
	 DwLs1dtYA+q0ADiRTIadKw2cPuU7tTJjsGyo0SbDDE+NSys0o5oueJK/rNGpAw5RKEJT5
	 69BfIbQSmJBhM+OoG2gvp1OyNjPC3hm2XatJneYqnrHtaICEnOjg3bjIoFqDdMO10PW6a
	 +Y9Rsg8zjUqYQVEVFFCw0qudFv+oT1/5qn8QV9SeaSYI4EZr1LO/pGD8spvGuwKdaYg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795718303;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=4QEfvBgI6q/TcmOfmdSbS579o2/RlaSdlWKUL5oeRHg=;
	b=CcIe/CnmyJk9NidHQ97YQjDE7uXH40infPCgcL/d5AuT0NCM9Ma8d2BXJ6d4SsJ1zZ2y
	 iVok22dl1TOfX/WHrRglvzaYaOdXG85QS+fr2+vFiLKGLUdFCNyzasYtqDECdVG+4PBZb
	 x0TvhbahbiqPwAkAZlX6/V3W4K2rUF9/ozE7YoWKPV+60wCyZ55TMXNX5eamGbr2u2hcX
	 FbwJrEzZxwOnnVggUkeqek6c4omfLzRqLsxD1IWeGnk6JbM1dcdDn8i1838FlHlOgAlOH
	 fPzSCy72K0UgUiTAGE3rOyqn7a/yl2HRHCjE9bUS9kgRHmQ8G88TeBH7Gay/Sba94IQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=fv4VTkli;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b="SCh8WIA/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 8ECD5F800AE
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 19:38:21 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 8ECD5F800AE
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=fv4VTkli;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=SCh8WIA/
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AQFuWGi2068976
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 18:38:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=wKhRPqNkIG6fPCBwmHdWSXbw4/Nf0HqMxDn
	ELoPBjMQ=; b=fv4VTklixmFUYwjniiesSq2bKFQDtBm6qGnPZ0kLTT9SMCbGYKY
	XxTAz9lMVwCh93OEhZkifCNe6nrpP4/ITinitYC49C/15WYLwFtoPcTkNAbP0/AJ
	O+Z6E+7CKj/hBWT7qhWaSllGcxJB3k0hK4sYoa07fpgZYvQTGqP9ukfXdEbUxKgO
	3A2teacFHPSlZ/aUchNYmxvghLpJPN6oEe1txM9ANxyWcJuVFfXU7/g4EUDglMEp
	p2djehEwW8ng6UrA06hplwc0JcLIlFFfzii8i/sKf9lTOhZPuEqLSrH1JaUOTsbQ
	CulWx8D1NoBuBNRi4yay4eyqpCIN2eSuJAQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j662y4866-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 18:38:18 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94960bd17b5so1146625785a.0
        for <alsa-devel@alsa-project.org>;
 Thu, 26 Nov 2026 10:38:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795718298; x=1796323098;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wKhRPqNkIG6fPCBwmHdWSXbw4/Nf0HqMxDnELoPBjMQ=;
        b=SCh8WIA/596CxieuO8I+cLIbjJMnbKehPWHWBOpUB48Bsq7RD0qIQXXS1sxJtTaQKx
         jv9sxUn6ahxS5rJs8EK4cLpOhtB+ABMkHYYRLlMfSj86/23/wYHBTzU2POZcWU2R8YkA
         Tu49YjkIUsJUktW2jKWA5xynd7JOSvU+a7Tljeg7g9EO1N6sEbPsljoqRIg6FCK9LAsV
         CXS4Q+YjblyDFaFtvPROj+URA5if+zTDDIalDl+HF04fATeO3VeBFrykbjzT7OuHUD/b
         79oVP8kNGxYgC5/hl6ag8VFWz0IzudCoAgzqPXRPfFUG9lv8kqlgtapQlOBbG7rILPnk
         1ZJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795718298; x=1796323098;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wKhRPqNkIG6fPCBwmHdWSXbw4/Nf0HqMxDnELoPBjMQ=;
        b=K4m+stJ5OQBrq4o8zvQRmU69ZN4seQPhkOcVkfQTwXV99FGI5vNopTgHpsFa2iNfOG
         NKCrCWjNrVRS7RMQPH+mnEr/ap32ynQ85sIxBxa4EzwIKrYWRy2bjzKyF+LWQ1ENDXEv
         F6J30MkZEw3FYRHoWFPaIfi2Q08NW6AVKiqHbC1PaOD2SUa7NGYfFbDDFGJzq1JHhjGA
         0/gzVDyYz4ERNM2cT/Bl8vSX/I1ccfyNcCYZHSOFstC9qUNDq1jpkYENInAeibg43mOg
         yabsWenIwh0xHhGefX4PZ0Y3yIE5QRwPz9+g4UuH6ohuO8Xk4wXKAOaHNHM/cXw/HC/x
         2suw==
X-Forwarded-Encrypted: i=1;
 AL+hErGhY95lR6LD4K6D0L1ZDJl6TmwwNch0tbcZLn/jhK8U0Vi9gtykwxQjAo6P6L6H0s1t7Gr7SnVPth3n@alsa-project.org
X-Gm-Message-State: APuU4Z+Yx1Evr3BgSSDNARet87FG5+H2L6XeVxW9jjRldfVglLb17JN9
	XG0nWJYPGS0c93MQ0ceE/u8HTzVGMrb28MdHGr6IwdowYmtruX281iiQSZOHk1pySBADxO/nAxk
	1gcIGmc64JsnNJ5HT/ccFQk2sBUGaETtFjplyGDJ4Z7KWmf7WnMaDf1yO79PSw2XL7w==
X-Gm-Gg: AZFdTZeG6CNLy0cpjJCJHiLrVSHP1tWaKKw6uddNJE1g5l7uD4pLWI9i+DcjC9kva/e
	/k6z6ktzSu0MJdj+q7rq16IDEbCd+5CEfVVfKYGqL+SCScNSxjqab5JGpMkTnbRR45j76RwY2Rm
	4K8yASfh2H6hJBEVKtbGzj23hUjddcv43bIAPdTl7s+S9YCoNvu96PCm+XUx8Q7SglrW3O/EnU6
	TRRoaqjTtaRwrNKzrp732EN3w4KTjqLwLlnoeXALZA8pcETmHUawkAs/71k8Xvm7Fp91JHuFPbT
	HqDlQyaKvd/zBI8Y3DF4a3qK0jnLmIgpW1D+c6W1hTI47XSSc4qP9SzQC5idQ7V9p96a95DIaF9
	KRWpTH8CFk8bqLwY8rg3/t182nnu7m0MjUNy0ZTj9aOBPWNElzmLuOMRxSPJGMBW2
X-Received: by 2002:a05:620a:4008:b0:947:832b:5527 with SMTP id
 af79cd13be357-949ba9a967emr3906149385a.42.1795718297528;
        Thu, 26 Nov 2026 10:38:17 -0800 (PST)
X-Received: by 2002:a05:620a:4008:b0:947:832b:5527 with SMTP id
 af79cd13be357-949ba9a967emr3906143185a.42.1795718296863;
        Thu, 26 Nov 2026 10:38:16 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb895f7bc1sm239659035e9.3.2026.11.26.10.38.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 26 Nov 2026 10:38:16 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: andersson@kernel.org, konrad.dybcio@oss.qualcomm.com,
 abel.vesa@linaro.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH 0/7] arm64: qcom: enable WCD9378 headset and DisplayPort audio
 on Glymur boards
Date: Thu, 26 Nov 2026 18:37:59 +0000
Message-ID: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI2MDA3MyBTYWx0ZWRfXxHwFH8NGXDgm
 U/ucG1KbPiqK5GhWXb2UfoVJ+C4nrcWomylM/U0xJliSAewdMOUMzOoBBVc/zZ7cDx6mZSMzs3L
 2GFXVP3oMEK1Qbsc5KYvgOe7vYW1thK5M10DPTqaPsBwbrPdARs6jMH6waRgQ/mICdNr87bmRb2
 tsWUgY6nsa+7R7QsxdN7VD32mQKbhkyH6Ea1pIbZZTkym9CzZT0XjSojn/97wVtRF7E0Mp3ATZh
 kpa1PD1EsHopIsmXui0HfSUAbqsUKIkaaVsuFowpXD7Yr/sB436Y4sN33lwVqQaewot12WiubAd
 /IeuEV3AjjYz9VVwV3Ih+rAKLArO25Gp/mJ30+10ZqbUi6Iqx0RE5wDi2qc28v6SDx6lqPZEn/R
 EPfsyxcZMK9YNXH5psdLT/kzy0uTNiNTSlg2xTrFHi3JIDERCTk13QFUobwYipzLw9rIcRxkRwi
 XKez66vRum4NcORhg6w==
X-Proofpoint-GUID: _-pclYW02Gg7xPZ5dFGYXWGYf7G2bqgY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI2MDA3MyBTYWx0ZWRfX6Qf79bjIzNoU
 QJDz3whMg+qRqriWuWPxi22YvznkIQ2oSkxauR+ZJCjhaUxQLjl1u5b6/vCk7rQudbe4sA0oC0C
 u4VPxiQjdhb3Kgosn6R29SW2KRnZhvA=
X-Proofpoint-ORIG-GUID: _-pclYW02Gg7xPZ5dFGYXWGYf7G2bqgY
X-Authority-Analysis: v=2.4 cv=W/KtxhWk c=1 sm=1 tr=0 ts=6b087c9a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=H8Vl9kw8bzbrLTmWWJQA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-26_04,2026-11-26_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 malwarescore=0 adultscore=0
 suspectscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611260073
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: BPLYQ3XJRTWQQKJNQDSBN2TJWVFKE6D2
X-Message-ID-Hash: BPLYQ3XJRTWQQKJNQDSBN2TJWVFKE6D2
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:30:45 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/BPLYQ3XJRTWQQKJNQDSBN2TJWVFKE6D2/>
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
 - SoundWire multi-master support and the Glymur LPASS clock
   controllers are already in linux-next.
 - WCD9378 SDCA codec changes are posted separately and must be
   applied first:
   https://lore.kernel.org/all/20261125171831.1458954-1-srinivas.kandagatla@oss.qualcomm.com/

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

 .../qcom/glymur-asus-zenbook-a16-ux3607oa.dts | 138 +++++++++++++++++-
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi      | 115 ++++++++++++++-
 arch/arm64/boot/dts/qcom/glymur.dtsi          | 100 +++++++++++++
 .../mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   |  83 ++++++++++-
 arch/arm64/configs/defconfig                  |   3 +
 5 files changed, 436 insertions(+), 3 deletions(-)

-- 
2.53.0

