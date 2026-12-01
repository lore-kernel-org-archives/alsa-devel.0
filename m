Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45044606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=kaZUOWPz;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VNWVWVyv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=So9xEEca
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id BC24560765;
	Wed,  2 Dec 2026 12:01:56 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz BC24560765
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209327;
	bh=HvZfO6NhAi/GAbgP5EBie54h/qsaorh1uNzpTesokdg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=kaZUOWPzZHW8mFJmOMAzBcE+rf3C8Newv0MwqUsPUMbNXZGF7jwFN6/RCntxQmHMu
	 51fq+QB+2NZLZq+aTbhKXATU8Yt+XLeG8+4E5Xk1O8rTQ1KIemqHyFCbXZkLLUUotA
	 ixykgN9xoyMiyQ7HoBjAcQiJjdsQbvZgSngP4XKI=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 42B08F89EA6; Wed,  2 Dec 2026 11:41:22 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id AD30CF89E9D;
	Wed,  2 Dec 2026 11:41:22 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8D8C3F805FB; Tue,  1 Dec 2026 13:48:56 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129323;
	b=fdwNakL0Ey+SrPkgLud2bSClGxuC0JP+6c3PA2eiCYj43+JcdzMJalhDAs0WIpBOqG+G
	 yxZlyZlhYU6Ai3YFikIJzaVCDt7PD1BsWBsJ5j2rzmhVOoi4Xy5txxTR4SMr7tCWFqbFX
	 qPNXiyidN+uVZqGC8Wqh+vCgCwuDfGwEi2Gi7MMN9uJk/nBiIH5P5p9d6rJzIQABlvGhb
	 yeTEgAXhb9ThdQkUQQvhjfSFcyIe8WmkSR4Z0CiGKyFeU+2wo7WIT5vsnIv+UFCHju3Ro
	 LNsXQPHRA+FKOsmOLQivBSKEJGHV8sPcEbYydGzqbaov4UfBrPL8yMAC3geq+obiqRg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129323;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=HvZfO6NhAi/GAbgP5EBie54h/qsaorh1uNzpTesokdg=;
	b=FxKmUL0sRjaXFyrhk817qPUdqInrEmtWWjaNPgqFHgW4P7OMBmjybfR7HuSU2Be/ACuK
	 ag0MC9zmVfvKWADec2RboT48ruUGG6Ha5x4UQ9610p5/er3GnKIpAV5Pt3MLneNSri6Bd
	 6Lhicn4+Iv6ypNlNN98cklo5Ot9tHeU9fwvcT1eboYcNAQisBJxmp1YwNtr6vMST68cTx
	 uxkfnEg6kgV/7HNvtA7i6n0WUfH6er+Cnb4P2RBhXvMohNttUJ1Mh+NIVFRHVmuyurNrq
	 HjueJHSq0KVcAdWvFjk+6SFiuMnedDSywFpelxohOFsl44HYmgRedVGYuW/ZeH/sc2Q==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=VNWVWVyv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=So9xEEca;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 4522BF8012A
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:48:42 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 4522BF8012A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=VNWVWVyv;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=So9xEEca
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQPMH2313359
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:48:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JE6OeoeYruh
	y5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=; b=VNWVWVyvpFZWBNw0ljGL1Sb3g03
	0V5oF7mdiZWmfyJXRN7PAgRam3T4heEbhHdWNCCwXdDrhb/nE71JX7ONy1xrGEx1
	321btTnZoyZz07kFglJiYtaQ3KliTJ/v5RbEZ4PSUhsqUyHbm846h02vzAezyJs/
	/1ImoHDQiCGM9e4PU84Hlyv8HfnWXWU0pAufl9Xvrn/FjW3wPz/M8QcppenjO5+v
	CDKOu4dnX7qSpQJIwpJVYjVOqWTvNiRyGVnq5Uj05Q8gGK9C13O3vOmps/8MGYBJ
	iAvbnMQfSDFjx0UrXxM0hL+4cJ/oPiq5DAW7zRJIE5wr6J0Si9KyZDoc/XA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62c9k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:48:40 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9495af07676so1711665985a.2
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129319; x=1796734119;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=So9xEEca9HIfZkOeGU3B9e1cVXiBdJoRIdq42NOA7OUerD0S7gt/EWjRWgKUI/dRg0
         81anuNeKkP5hGsNy1osi+2MP3dSerKUMb2XjonBxRVVtOXPv4EyIeOWeTXXbLzN+/EdA
         uu6f1xpTXm+PGkILx2tsDyXCeT9cqNIFXKgSvhNEL3mLnZB3KuxkxQj0QeQJ+XgZ54AK
         zd4nO8m5iCql7DbjnReKnjLnyLUW/fljo7eLMIYsgQcok9Ns0aU5pFLSyZCzxH2zY2n8
         VSqQgXdBSxnbjhE/FWhbkBs+VsTM6poTNPf2M4KH73o+BRoaWlv3Wg/1FXI9YO2NZ4Zc
         1Dlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129319; x=1796734119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=iZOLilDD57LrQBjMHGeYOML0UWuCy5fG9kGCONc38Zii1bfxYpl6JTSdC3u7UWrhKq
         Noyx/U0ntD1uTXgtP+QjkjKgKhCT17t/1ZIveWkkAjj6a2fXpazsWFnABDj7iBMcikHa
         Uld1SbF5GuMB37phsTvO43yO1bSPRQ1ZnjgfAtzpqassUoQvPIQNR/guVLnmYce1ZBWa
         G7aKydRIi6Y/A1hI4P0zCVmn2LKZXpiuKVucwrHSaTTDRoZh+U1i5ugTA/1gqBACb5Rt
         BI7o0OZxl7TKTmOf8xDHcnHB8KrwdBhRbXRpevuWddEiDe1eI9b9ISduXaLJAwzdmkrz
         Mfig==
X-Forwarded-Encrypted: i=1;
 AL+hErHK264aV4u7crg9mb+iLZIMZy0r+OMdkPrEKhNsugd+eki0rgrSs3G3UDOlu/4aF6RejMwOxVBJN6s/@alsa-project.org
X-Gm-Message-State: APuU4Z/Y/7M4/7CGYol+kpSI6t06uyznTnSPDsSku/y+KNyqRF3btker
	2dKH9wjANzUBqFU1B5jTPbRD9cRIZSTVOirw7gAmdSfSerspY10Mp1/+5YbOeWORbMdZuPhh291
	CqhAOs7I84qveMlOAtKU/rwu6zX9cHy6JmkrGCN/kH4g15uQ2HJpGICPrnjaY7r7SbQ==
X-Gm-Gg: AZFdTZeoj1zDjZ3DnUTOO7TscbC6ced5wiy4STSCVkkMNKaasqHBfIAPskOg9954uiX
	hiGG7CeoqjXC8Gsbg/NxHPbZjoSFacDEcujShPX6xKElLJJurPMckKFOrYMrog8VSSZXQv4XmOj
	nhOpNO5n5ReR9mzdPm7YGIBCY2W1ubqR7vLbIsE4XhHxGI6LgAyn2iiebWpa3c8Keu/uracVzKD
	eBcKuGc4qG7b0D8Iz/XYAfaGo1oQg2yDP3xc27Kvs1Yu0sgS9cF47wBEPWhTa/rO5HLQCEo1QhD
	s8+oUlbe0sq2Nir7Qta1f+FarkOps58IZgUe7hkFMVCYOSwe6jZ9kndOSDXmCGjfDVEXGmf8cQA
	kx6PvcAHznH+NV27k2NDOiSIifX3M+bENwfxXOs2RZ6A312BZ6cRNZgDDwWxw9eab
X-Received: by 2002:a05:620a:4627:b0:949:7759:7faa with SMTP id
 af79cd13be357-949ba9f7e60mr6448140885a.60.1796129319247;
        Tue, 01 Dec 2026 04:48:39 -0800 (PST)
X-Received: by 2002:a05:620a:4627:b0:949:7759:7faa with SMTP id
 af79cd13be357-949ba9f7e60mr6448135785a.60.1796129318794;
        Tue, 01 Dec 2026 04:48:38 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:38 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org,
 Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v4 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker
 protection VI feedback
Date: Tue,  1 Dec 2026 12:47:51 +0000
Message-ID: <20261201124753.196748-23-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXyMoOS0GFFOLV
 1wNQ7gFY+hcChB+38ZgkXBN6rKqrrVf8R3TFPqZDT2hdv5UjlJbT8WgM7AncgXuPBIRh7cs6c2T
 BqSHSW8D/P579VpebB+InHHLRMLZxhM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXwwf0qNC/Erz4
 azzNXZdEJvcP6mslourUwHpSzmgpIR+rnKPih/bV7RYx959w9oQhtKygRSeOwmllJYxg+RvqnTs
 0i9fbv1qh+OKPmeBjiwVFwK5T0AHChVGmeZzILZzfZ9waJFcZG0YfdjWM4Qde2euotP4ntrKgRl
 5b4taRgm093wWo+rqwm0MX9EH5nmj88WwALaK4J2/I66s45siDeyhZ7EMFQyE2G0oyOeBmurHbG
 YJBmVSAuzKnPo3S4GqAoVw5qehaqiIvpmLWRAgmjzIoCzy7xn/Nw9esn/lTp7zZoHVKrhytCI5U
 WBm6D+Cswhe1il8WUExBIM0AlhgfduHlDzUWnPtLp2/J0hHQ/jewnFQW+G2cdX3l90mWSPQMTDh
 mUxbyRo2DFqeprhtgRipc1I1HBt92n8vEQGwSDxz4p8OJetQpfiVNzvt2mEflwFH050u0Jw7I1O
 GievmiBlFMfz7Ouc1nQ==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ec228 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=Iq1yyRatR_DTk_j4oukA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: f-KDEWARUlMAb8AAKON5I3rZ6ckdNMPo
X-Proofpoint-GUID: f-KDEWARUlMAb8AAKON5I3rZ6ckdNMPo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 3L4BX672NSZLEWDOW4W2SPQDNIQ6Z7JO
X-Message-ID-Hash: 3L4BX672NSZLEWDOW4W2SPQDNIQ6Z7JO
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:59 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/3L4BX672NSZLEWDOW4W2SPQDNIQ6Z7JO/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAIs to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The playback-side WSA SPKR codec DAIs sit next to the speaker-
protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
buses on the same WSA Playback link. One MM1 playback open brings up
both chains via the machine driver's multi_direction_codecs flag; the
SP<->SP_VI control link in the topology handles the DSP-side pairing.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 58158b51fe29..93bee2a97e54 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -257,10 +257,16 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_woofer>, <&left_tweeter>,
+				sound-dai = <&left_woofer 0>, <&left_tweeter 0>,
 					    <&swr0 0>, <&lpass_wsamacro 0>,
-					    <&right_woofer>, <&right_tweeter>,
-					    <&swr3 0>, <&lpass_wsa2macro 0>;
+					    <&left_woofer 1>, <&left_tweeter 1>,
+					    <&swr0 12>, <&swr0 13>,
+					    <&lpass_wsamacro 2>,
+					    <&right_woofer 0>, <&right_tweeter 0>,
+					    <&swr3 0>, <&lpass_wsa2macro 0>,
+					    <&right_woofer 1>, <&right_tweeter 1>,
+					    <&swr3 12>, <&swr3 13>,
+					    <&lpass_wsa2macro 2>;
 			};
 
 			platform {
@@ -923,7 +929,7 @@ left_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -935,7 +941,7 @@ left_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -951,7 +957,7 @@ right_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -963,7 +969,7 @@ right_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
-- 
2.53.0

