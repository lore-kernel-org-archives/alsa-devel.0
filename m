Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A4CE606A338
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=XSds0M1g;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MMsdKONr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dlucypPG
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id A865E604FD;
	Wed,  2 Dec 2026 11:50:28 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz A865E604FD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208638;
	bh=qw5Itwwtrar7IKOYl/rjM43ylw7kvOcIcx8hCBf9YJY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=XSds0M1gqzXfhy/2Zd930DSY53b8VqM+/ipslTzD36ZHuyRyiC6jaYCDwn3dXI7Sf
	 42UNBNQYWXVVUANzu7swGYDLcGrOjxjU2uTbTYRfBpBsgumgIvqMcD0ohtot/NWyjg
	 u9zG4t+M7SkWZb1DL8psD8e/Xc2aSMb1WBCx8JoA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8EB98F89AD8; Wed,  2 Dec 2026 11:38:01 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4D4F2F89ADB;
	Wed,  2 Dec 2026 11:38:01 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D7454F8026A; Mon, 30 Nov 2026 22:23:56 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796073836;
	b=XKOFS0ITuV4nBFWHDzst/ZJuWYl4t8JwLdrftkVXU/Wwfb/lwdKTDa07Gf22zpRC4GFH
	 p+T8jfBcPzgPOSzFM9ls0PQ5RsZworqkKTk+KsE8ncdHiqHdXbO1GDLPs8I0HCJQIB4aw
	 mSvnXghIo230P+ZqTKoRdDdIbMts656DI5QqFk2IwuQhE6WviFS2ObnFETdqQ6Rn1xUUe
	 9uAV9kULtTzmcL48B2QEreFaIyzmM9/oqLe1PJ9Ydr7S/GRzHuKTHLBCtrh9V7t8FRffY
	 G5bYonPqvFwt/693XnQrgssZaTo0SiyGmmXnK0gPmoq3i3YmXu1Nxu3hzTcuIRSWqJA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796073836;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=qw5Itwwtrar7IKOYl/rjM43ylw7kvOcIcx8hCBf9YJY=;
	b=ibc1hwvpNhDAXXYnvZoDeGLCoYJlAbIthpzbYgqlPjsZC8vu4YEYHHMVjVMZI+KRG1rV
	 BNtm4+OJMULko4aGTlFmDo7ONMaDWhG9KupjembDZZJZ8jY92B6bVJm2Pu0SiFnZOGguW
	 L8RD8IFwxerv3CBbnFA6VW/QQziHh44SmpF1rcLdNTTCvx6GARrG06FvagOfksBNXlDoX
	 9z39bbFhlRi2MWdFdTa55akDEvLeNpYcg1npNA9Y3uYpmflax1ksD6ZjA44A0IKVNGK+C
	 KaOljQG2L3tbH7bLZ2qto+RIsF5Rcuju0jPRFgkoyoNcWkPu9Tr8jPZME7U0P1s13Uw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=MMsdKONr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=dlucypPG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id AD514F8025F
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:23:54 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz AD514F8025F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=MMsdKONr;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=dlucypPG
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQI4a1826595
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rKCI5Ok+ZKJ
	pAOxqGauVLesIbv0sFpRIB7mWggRGEMI=; b=MMsdKONrhvIeNjZWnfEry0tvCf1
	ctmP2VBF8MUNFvE5y0nzbAXa5YpC7iShDJTxMTHT8E4jO192DJKiNPq4ZtHchtqm
	sSBmP7WzdzAqr52q7h6rKjZtsyZDYnCoxCGL9mpzIep44ZWsP219NDzcVLrpFf4s
	LV7l6n/wuQUPdrB8PxA4RPuG/XXnFjJ9OMQ7LxoUh/lArBEebPgSUEQn6HyrcaL/
	i8mJPBylI+3ZCcbzSwnqJhfS7yCkf2yCtPuXK23tjU/eYyN9ZdkNicI9v9s1GvM9
	sxrsYeAybboWlcyrGrcuPNPWXRp0aAIXw7RLM84LdQzUOjaIheFSdDzlPbg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3h8g2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:53 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-948d83322f6so1081769485a.1
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 13:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073833; x=1796678633;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rKCI5Ok+ZKJpAOxqGauVLesIbv0sFpRIB7mWggRGEMI=;
        b=dlucypPGAGBw2BCteO5e91KY6UU9WdlH0qadlFuAl7XBjp3eOZ83Oa68TqEpT9RzUw
         7NEl+YOov9wPEpcaDIbC57Z8na8Yr/yTrDZrtuBq0eNT/qVnwEZ3ORqaApbqcEczkCZc
         51q0JTy1SW5ohJMPa7sxd05utEMOQ1VOTtxU4PBvJTQmkZSuyGZlRu96AZoJ0H2QJmVi
         85rRi2erED+LgOimt2nC/hg65mPn2T0js/4PUeCD0jqew9D9zkDFrcVBses8y12xPh7t
         GReBXEzEWUjClcv2kvX3TjMFRXmeq6zofddEMEVXLqJEZHDRb/+8G5DSkPnDCmKxS+z1
         CkOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073833; x=1796678633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rKCI5Ok+ZKJpAOxqGauVLesIbv0sFpRIB7mWggRGEMI=;
        b=HrNSLlW/bOtXU+x8mwtJqGH4seeHa1WQ5+bUln0juUSRpGGOBEKD/QyTFtNwS0t8Jx
         Fz2AmGDvwvcs+v49rfvx97a7FXZSGmvgw6RRaej26kSoOxVBNRSi96SxmwS+wPndLIMF
         8wu0gnTb1XwoEjjIDMcSg/Hh+DI7DhDIeEQQESNmt+e65uGyUiPwEmstjq9O1juRUhpo
         PWlgQRdmzd8QyW1nDidzyNVsRTOgUTpiqXNXfWtJBIdgEXR+GcQkX2PH9FN3AWF0PFWZ
         gWAQ37zsQ8/S58EtjLw+z6yMTVwm0AxjpAuCl7fKu4RsHwuhnhm4S/M2tl1JhspMAiyg
         Ixlg==
X-Forwarded-Encrypted: i=1;
 AL+hErE/9mRw+rg2VbofjmxATkC6/O+qJEpVMhQpMixQFwyCVYq/BroITdNRm+QVy1agNVS20TyzjeHY4AFK@alsa-project.org
X-Gm-Message-State: APuU4Z+BOApqIEh+qWPqAImNsZJEu/0kTBbIOF09uw3+h0hp2XVpMysa
	w4xNOf6EPbHVJyVS2sk6G72dzVdGMWMW6TF1Az827fKSyoB9CmVcCAK1/TQsb7pDVwEhy6yCmpo
	uAwrYfd9GHE/sSuY2luXW12qFmgL5ohh4WtbsFr3YmFsJ+hXhcQA+Kfcf2EDBo+SZPw==
X-Gm-Gg: AZFdTZcozQzCC64pA+5a+kdqbE2NxIaZ4bZAPLVBCGRUwojR4+V7xwgE14Tl1DZ3dM4
	+jlcsNz6VlCAxP7qJsk2QjN9jwQRAUfgcl4dPhEL+ZRZbAk4cpTYtoe2CplEmYsYG3VOVeQ0rOD
	kAGuPPD+P7etsX4N0Yk656fLk4GFabxLdoaDaN8MFUuMOcQ8C2IGDYuuTcl5r8a1FqPfZPDkMOC
	zc5Kci+20Xrnoubpq+0/TWh3iNOdKAeKLFXjzTvu//IdyyoVxS8LLZOUJWSFNGujS11WOmRNgad
	ri+lZYJEQ79lzhjmraWrJkmzeg7DlHMd0NxFQ2aptudN5BdVwW1RHAdTfKpOZuySxUemw/Tnb5u
	r+XqmYMvS8zULoaGs/FgdLqOEh4YU1JWB41PDvWtQJ9QLJkAbqHhcZCB2ScmLsW3o
X-Received: by 2002:a05:620a:27c1:b0:93f:1ed3:a9cc with SMTP id
 af79cd13be357-949ba9b3a47mr5871638185a.17.1796073832724;
        Mon, 30 Nov 2026 13:23:52 -0800 (PST)
X-Received: by 2002:a05:620a:27c1:b0:93f:1ed3:a9cc with SMTP id
 af79cd13be357-949ba9b3a47mr5871633985a.17.1796073832306;
        Mon, 30 Nov 2026 13:23:52 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:51 -0800 (PST)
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v3 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker
 protection VI feedback
Date: Mon, 30 Nov 2026 21:22:58 +0000
Message-ID: <20261130212258.7376-25-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 86ECxeTAfCY9VCPv6ljKRfqQqwSU3T8B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX038O/WjmSHwd
 i9O0hXjkIjvHe/LrVOaewtFV48hZQg5i8+t5nA295362UB5YKmSbP3Byk7BSKUW7y/0qESp6oAp
 hHx7MjDjYtiYTwkDUkWcRIw9HHGvdweC1o0y0E+84raA/svN0v6bQ9xnTaytIoizVidisKn8GrG
 X7EVGhhsu9JQ4tglSZHV9Xrq/opjVCYuyHEgKaZ5S1ZHCT7+WTI8iwfRfwxFLIvYBYTRkRIPy0x
 5nKK4oUfQ4XGdzIqGF730x+d8vUUHfEbfMOeWejiRA8/l9NnkXniZ2LqZUmeF3IaBUUJseqj0Ef
 ocicit2cHu3KbVLTOTMW6t/qdOil0HhS/eGVDR2W16r3N/doV8qoQyXAh9we6SrHQXihOV4iNIF
 UH2/IoDAAZigXoV2FeHULyVVFoYFNrF1OMIc6j9OhQ1OqZ3gBl/8wXYdKuxTgpCAk/GuPWRtmdB
 bC96dhkyweYTM06gXbQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXyzo498dteGio
 XtWIJAfBS4jrUokDDRJf4DpxDJtdva/XguJItGuPp09p6zv00rf1HVoX4F5Ej7SNCgdGX15jmYm
 /BffYc6m7ce6g2od3HeDexicMvxrw5Y=
X-Proofpoint-GUID: 86ECxeTAfCY9VCPv6ljKRfqQqwSU3T8B
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0de969 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=07M9w8tHMIt6-5hUJIIA:9 a=PEH46H7Ffwr30OY-TuGO:22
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
Message-ID-Hash: MBCC6Y44PK3PAQ36H6NVIVJKZMFZBACF
X-Message-ID-Hash: MBCC6Y44PK3PAQ36H6NVIVJKZMFZBACF
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:35:03 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/MBCC6Y44PK3PAQ36H6NVIVJKZMFZBACF/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAI to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The VI sense master ports (10 and 11) are picked up from the VISENSE
slot of the per-speaker qcom,port-mapping, which differs from the
mahua-t14s Gen 7 layout (12/13).

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
index 1536ad8d4793..2c7166e15097 100644
--- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
@@ -477,8 +477,20 @@ cpu {
 				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
 			};
 
+			/*
+			 * WSA SPKR playback-side codec DAIs plus the WSA
+			 * speaker-protection VI capture-side DAIs. One MM1
+			 * playback open brings up both chains via the
+			 * machine driver's multi_direction_codecs flag;
+			 * the SP<->SP_VI control link in the tplg handles
+			 * the DSP-side pairing.
+			 */
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>, <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 10>, <&swr0 11>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -1452,7 +1464,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
@@ -1464,7 +1476,7 @@ right_spkr: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrRight";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
-- 
2.53.0

