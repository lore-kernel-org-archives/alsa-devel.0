Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 596C9606A31A
	for <alsa-devel@archiver.kernel.org>; Sat, 26 Dec 2026 13:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=pbQMvtrr
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id D35F8601E0;
	Sat, 26 Dec 2026 14:17:35 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz D35F8601E0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798291065;
	bh=oaRi8o1+6P0R86re39uTSYWXiTv4yNmoLaVehAtOdao=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=pbQMvtrrKr2nke/GxOZK47xaVDR3bcgxOF7+IF1WNZvNfk2yst3LTySB8lQYAZT8n
	 VWDwKeUWhbWzsBaTBWnn+uzKf3zod+NGT++TQJTBUmMdfYiwVNV/GyFTcrEpH+AIdv
	 W5Ehqc3Gp+a9IBjwzv3/o839Gp5i1T8ZdjoIsFpk=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 76931F805FA; Sat, 26 Dec 2026 14:17:11 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4449EF80603;
	Sat, 26 Dec 2026 14:17:11 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D3DDEF805C7; Sat, 26 Dec 2026 14:17:05 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798291025;
	b=XK6UbbSFDtOPCS7svEiZpEy6TIkS9UkMnuCUq1gwNV+uMytpiwwRE2I2/Xs8+VZLaOOW
	 R+SuLnxPqcKNOv9oUh6rPbHVTIGpEh94cQViP2XTbFpDhX3QWKqKjrndSKVcjt1gk83Of
	 aflMQHbcDFcWd/DH8IgbbLyCuZdQltifdfBXqabCfKOo4IGcEJ9sVYqXDKw+3eKrfced/
	 1MKNz6CiBJm31cENWVntxV1vBZujXoAj9FTNeE7nCjWNmuV2/YM1MQ6100ta7ZwytHE1J
	 Lbm29J+oaDH4xFHF3bb8zbuY7HS28DAZaanEI2dibGAl12TQ2mxRbBrZo3rW76EWd8g==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798291025;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=oaRi8o1+6P0R86re39uTSYWXiTv4yNmoLaVehAtOdao=;
	b=h3JmzKzvbO8f1a39QuYwWLI5G46QZwbLg8vZp0MTDS2XlokVwYXaNIqA23gIsgtdpIi4
	 qeo/0jIy0aDwhd7v8Plnt13FaODbZX3DTMFLhcGBExKnpuNw2uIsc0NijwSRdlBYGARmk
	 nwR4TcPxqoiM1+k83QRZeUZXnCU2wXb0ABgbKbr/HZd8bNy0yO7tNVrnrA0MCpco+24Br
	 M3YMK8xgxYs/bRSfabSrE0YRUMBHQdyS5FqZVw5OHostCC97Qshn271SGgQmGJTDBbPe0
	 HvGp62Xp9uQik5Edq/A5xPcdZmSiCpdToLzWz7FnWiBUbDpKwbJiEtKMRl0dfNyRY0Q==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 35CE2F800D2
	for <alsa-devel@alsa-project.org>; Sat, 26 Dec 2026 14:17:02 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 35CE2F800D2
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f4d02855509e00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/976@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/976@alsa-project.org>
Subject: ucm2: Qualcomm: x1e80100: add Lenovo IdeaPad 5 2-in-1 14Q8X9 support
Date: Sat, 26 Dec 2026 14:17:05 +0100 (CET)
Message-ID-Hash: TTVVH4HWR4SELHMTNCXQGLMX252S7FOA
X-Message-ID-Hash: TTVVH4HWR4SELHMTNCXQGLMX252S7FOA
X-MailFrom: github@alsa-project.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation;
 nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size;
 news-moderation; no-subject; digests; suspicious-header
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/TTVVH4HWR4SELHMTNCXQGLMX252S7FOA/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

YWxzYS1wcm9qZWN0L2Fsc2EtdWNtLWNvbmYgcHVsbCByZXF1ZXN0ICM5NzYgd2FzIG9wZW5lZCBm
cm9tIGpnbGF0aGU6CgpUaGUgTGVub3ZvIElkZWFQYWQgNSAyLWluLTEgMTRROFg5ICg4M0dILCBE
TUkgYExFTk9WTy1JZGVhUGFkIDUgMi1pbi0xIDE0UThYOS1MTlZOQjE2MTIxNmApIG1hdGNoZXMg
dGhlIGNhc2UtaW5zZW5zaXRpdmUgYElkZWFwYWQuKmAgcmVnZXggaW4gYHgxZTgwMTAwLmNvbmZg
IGFuZCBsb2FkcyBgTEVOT1ZPLVQxNHMuY29uZmAsIHdoaWNoIHJvdXRlcyBgVkEgRE1JQzBgL2BE
TUlDMWAuIE9uIHRoZSA4M0dILCB0aGUgaW50ZXJuYWwgZHVhbC1ETUlDIGFycmF5IGlzIHdpcmVk
IHRvIGBWQSBETUlDMmAvYERNSUMzYCAoYmlhc2VkIGZyb20gV0NEOTM4eCBgTUlDIEJJQVMzYCks
IHNvIGNhcHR1cmUgcmVjb3JkcyBzaWxlbmNlLgoKVGhpcyBhZGRzOgotIGB1Y20yL2NvZGVjcy9x
Y29tLWxwYXNzL3ZhLW1hY3JvL0RNSUN7MiwzfXtFbmFibGUsRGlzYWJsZX1TZXEuY29uZmA6IHJv
dXRlcyBgRE1JQzJgIHZpYSBgVkEgRE1JQyBNVVgwYC9gREVDMGAgYW5kIGBETUlDM2AgdmlhIGBW
QSBETUlDIE1VWDFgL2BERUMxYCwga2VlcGluZyBjYXB0dXJlIG9uIHRoZSBmaXJzdCB0d28gVkEg
c2xvdHMgYWN0aXZhdGVkIGZvciBzdGVyZW8gYFZBX0NPREVDX0RNQV9UWF8wYC4KLSBgdWNtMi9R
dWFsY29tbS94MWU4MDEwMC9MRU5PVk8tSWRlYVBhZC01LTJpbjEuY29uZmAgYW5kIGBJZGVhUGFk
NS0yaW4xLUhpRmkuY29uZmA6IG1pcnJvcnMgdGhlIFQxNHMgcHJvZmlsZSB3aXRoIHRoZSBgTWlj
YCBkZXZpY2Ugc3dpdGNoZWQgdG8gYERNSUMyYC9gRE1JQzNgLgotIGB1Y20yL1F1YWxjb21tL3gx
ZTgwMTAwL3gxZTgwMTAwLmNvbmZgOiBhZGRzIGEgbmVzdGVkIGBMRU5PVk8tSWRlYVBhZCA1IDIt
aW4tMS4qYCBtYXRjaCBpbnNpZGUgdGhlIFQxNHMgYElmYCBibG9jayAoYXZvaWRpbmcgYSBzZWNv
bmQgdG9wLWxldmVsIG1hdGNoIHRoYXQgd291bGQgbWVyZ2UgYm90aCBwcm9maWxlcyksIGxlYXZp
bmcgdGhlIElkZWFQYWQgU2xpbSA1eCAoYDgzSExgLCBgRE1JQzBgL2BETUlDMWApIGFuZCBvdGhl
ciBJZGVhcGFkcyB1bmNoYW5nZWQuCgpUZXN0ZWQgb24gTGVub3ZvIElkZWFQYWQgNSAyLWluLTEg
MTRROFg5ICg4M0dILCBYMVA0MjEwMCkgd2l0aCB0aGUgc2hhcmVkIGBYMUU4MDEwMC1MRU5PVk8t
SWRlYXBhZC01LXRwbGcuYmluYCB0b3BvbG9neSAoaHR0cHM6Ly9naXRodWIuY29tL2xpbnV4LW1z
bS9hdWRpb3JlYWNoLXRvcG9sb2d5L3B1bGwvMTAxKSDigJQgaW50ZXJuYWwgc3RlcmVvIG1pY3Jv
cGhvbmVzIGFuZCBQaXBlV2lyZSBjYXB0dXJlIHdvcmsgY2xlYW5seS4KClJlcXVlc3QgVVJMICAg
OiBodHRwczovL2dpdGh1Yi5jb20vYWxzYS1wcm9qZWN0L2Fsc2EtdWNtLWNvbmYvcHVsbC85NzYK
UGF0Y2ggVVJMICAgICA6IGh0dHBzOi8vZ2l0aHViLmNvbS9hbHNhLXByb2plY3QvYWxzYS11Y20t
Y29uZi9wdWxsLzk3Ni5wYXRjaApSZXBvc2l0b3J5IFVSTDogaHR0cHM6Ly9naXRodWIuY29tL2Fs
c2EtcHJvamVjdC9hbHNhLXVjbS1jb25mCg==
