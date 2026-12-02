Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51902606A339
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 06:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T8WG4v19;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UHubRc+Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cbnXcfODA0xeoHE0MNVfkwAIvfo9eq5LsFNtUi+aHVc=; b=T8WG4v19RY4/cVZjDsA0f70BIS
	jeMpbEPq8iwHVto8kbZDRZ84pj0hs7FlWBqZh7s0dmGz3ZWVVTZAvB3UlP9pMVqQ3xrvkT5GjKgHi
	qDcKi1SQY+zTn9Xa++/N/DmFCNIK6yrzA04yF4/wITm6hnQLSvJgY1US7aPIttnHdXJKJgdbXqEcg
	4jsiIP4iNkupGSD5zYo5Ay6kJDOb2qtgsPmOS5X9zv9/bDVmTbYo8IiJftp144hH8xFUcCbdo9plH
	d08Z+Hd/VkIhBlYcW/2IlwabVKXtTZ10NTQC0a8S/MYsMbubLBJMYrzkNovHO9BO98Ek7n2pfO3Z0
	lMWux5BQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeDv-0000000AS5A-03ZZ;
	Wed, 02 Dec 2026 06:53:51 +0000
Received: from mail-yx1-xb12a.google.com ([2607:f8b0:4864:20::b12a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeDs-0000000AS3X-31ll
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 06:53:50 +0000
Received: by mail-yx1-xb12a.google.com with SMTP id 956f58d0204a3-67db23d8892so13656406d50.2
        for <kexec@lists.infradead.org>; Tue, 01 Dec 2026 22:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796194427; x=1796799227; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cbnXcfODA0xeoHE0MNVfkwAIvfo9eq5LsFNtUi+aHVc=;
        b=UHubRc+YRb5Mr4BwUhZLRfSbmCpxM+PLrbqhYGgfOw+e7pIJUC0UXX7UoT3pB4qXCo
         /hRlVefzxpeN8swLKNQPfvKSh08vet1Du1tCe8hi939KLHXUHrpq8zfu4c02CkTIq4+g
         r9/vQ8dbqIIyipJzyCa2AhuMTdx55tHJ8kwjQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194427; x=1796799227;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cbnXcfODA0xeoHE0MNVfkwAIvfo9eq5LsFNtUi+aHVc=;
        b=enI3dHAhobcmy3POcyCIOmv+4/+44uWfHcLn1mButIUcKnxQTDKCx9OLawwTa4zDhK
         CCZahjaJ3QFad+uVq9qyacqMpM7UJoDZEgCnlOopOtbC2thJqcnKOcU+/yBjhMAg0yhT
         oZJAM6Pxbnp5QCCW9afvySWXCiC4vVuUz0yurijHcIvDY820QALweP3n+CrI/1UShsk4
         /uU0Fm577GJ2BfFkRzz63bWTNMNVoZXf/Wwb92J0h0swg0OSqqdVWwv31RghJYoVCQPe
         l/iYvpdlfMjbUN+cRBRyGL8ksul7Vhh/O0NRVlbCMAdbm/eXT81uRNjyEv/RByVeGBJF
         LTVQ==
X-Forwarded-Encrypted: i=1; AL+hErEO74LGRLye8kPwb8VvHlqCXNCWYjl2SHl+wamGGozp0fjM4qjhkbmQx+4DvpYwbUdk0F5K9w==@lists.infradead.org
X-Gm-Message-State: APuU4Z9iGop0I3UZvuDPgNQA8iDBiNsAZT7E0oQbos8YVHFmNfTMVuRe
	hmz1iY1KLg6LM0sG7kvhawj0ocC5Q0giOQDWpsUJM0650wPmBZMXPhBqKVsgZJgMBr8=
X-Gm-Gg: AZFdTZd6xJPezITuhfh/jSUddbBcffKYrGdW3zEy6wnQbVAjXN0DhIF9pLmuQ+QexYB
	iQ8e+D31Yx8+xcwGxRu1ke2PcPwg+5STQdZoWmfTEVdt3ipgzjVniKhxqv8bCVajewcUFMyc2m8
	1hza4JZ6rnAORnmkEtd7ijYdlO13bzv64DIF9q6AUYGnYmTuW9iAfn9hlNVO0ghl3Wt5rdGE9y9
	6GupQ4F0f7Rhk2VdmGLIeCKCieItP+ApidR0o8a1GzMfFjHFezZX8yasPoqF/9/OvwVOmTZ3S2e
	uK+oXyI84gvFNO5ygTZ0DsgVa/MA1w2qf6WDP6ODdf38DHXkOfW4Z6riIiOILKRi04KlGP48Dzf
	se7kLQ6+WlihGWO0CxM+B4Ar+LecsKSW/uQvDOFY+gEp4WSh5FddF987KKwBMyPFJLxYqJFhMG0
	FcPQiC7KKohk7OfpmaIR3kzBpQRgXTjGkJenqkA3WOJDNFCCsSdJ1rkbOH/iqYbQBASDmyUvsYy
	BdMFTz3O2f7nnMEhrhvO4V2ZoDUeyWGGY7bxJ8CCOMDY7FSX+dM4Rue+HxNhUV4tKDApD0BFtv8
	dkLDsFHSb/WdyBKwiGdL0KSJuHUfwr+yXuxUK+V6lt9Itry5faYkzXPfwBVzYuXWlXnxXZoU93u
	I7zkTwqDzeTbUC1cXf1I5embU1t74EUBKTCvEzSwLL8wJUNFsirC4OSUwHg++gkbg8LLfylBEMG
	SUoyWhPcUI7ludQMXho/A0MSDjXFscmJ0XfIw0//e6WwGot7eEEnchqPA2YLEz2BV1mmx94UWt9
	yIP+NtiyRARzq7J9ZNWsHkU
X-Received: by 2002:a05:690e:4146:b0:67d:bda2:a4f6 with SMTP id 956f58d0204a3-67df44c4aabmr21244487d50.108.1796194427488;
        Tue, 01 Dec 2026 22:53:47 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33554b5sm17680518d50.13.2026.12.01.22.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:53:46 -0800 (PST)
Date: Tue, 01 Dec 2026 22:53:44 -0800
Message-ID: <2b8066fe1f98c6063b94de5bf14e926ba13a58e6.1796194107.git.chris@chrisdown.name>
In-Reply-To: <cover.1796194107.git.chris@chrisdown.name>
References: <cover.1796194107.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/2] liveupdate: Return -ENOTTY for unknown ioctl numbers
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_225348_793687_38577A25 
X-CRM114-Status: GOOD (  18.13  )
X-Spam-Score: -2.1 (--)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

include/uapi/linux/liveupdate.h documents the errno contract for
/dev/liveupdate and session fds: ENOTTY means "the IOCTL number itself
is not supported at all", and EINVAL means "everything about the IOCTL
was understood, but a field is not correct". luo_ioctl() and
luo_session_ioctl() only keep that promise when the command number
lands inside their ops table. If _IOC_NR(cmd) falls outside it, they
return -EINVAL, but they return -ENOIOCTLCMD (which userspace sees as
ENOTTY) when the number is in the table and the full command does not
match.

This matters most for feature detection. Say a program built against a
newer uAPI calls an ioctl the running kernel does not have yet, such as
LIVEUPDATE_SESSION_GET_NAME on a kernel that predates it. It gets
EINVAL, which is exactly what a known ioctl with a bad argument
returns, so it cannot tell "unsupported" from "I passed something
wrong". A kernel that returns ENOTTY for the same number is
unambiguous.

It also shows up when something probes an fd it did not create, which
session fds allow since they can be passed around (eg. via a service
manager's fd store). Current glibc sends TCGETS2 from isatty() and
tcgetattr(), and its number is outside both tables:

    isatty(luo_fd)                         -> EINVAL
    isatty(session_fd)                     -> EINVAL
    ioctl(session_fd, TCGETS, buf)         -> EINVAL
    ioctl(session_fd, _IO('T', 0x40), buf) -> ENOTTY

Documentation/driver-api/ioctl.rst also says an unknown command should
get -ENOTTY or -ENOIOCTLCMD and that returning -EINVAL there is wrong.

Let's return -ENOIOCTLCMD for out-of-range numbers too, as the in-range
mismatch already does. This does change the errno for a released
interface, but the selftests only expect EINVAL for known commands with
bad arguments, and those still get EINVAL, E2BIG and so on from the
later checks. systemd's fd_get_luo_session_name() already treats ENOTTY
and EINVAL alike when it falls back for a missing GET_NAME, and its
other LUO ioctls only issue commands the kernel knows.

Fixes: 81cd25d263a1 ("liveupdate: luo_core: add user interface")
Fixes: 16cec0d26521 ("liveupdate: luo_session: add ioctls for file preservation")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/luo_core.c    | 2 +-
 kernel/liveupdate/luo_session.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index a9215eca9e7e..34422b81beaf 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -394,7 +394,7 @@ static long luo_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
 
 	nr = _IOC_NR(cmd);
 	if (nr - LIVEUPDATE_CMD_BASE >= ARRAY_SIZE(luo_ioctl_ops))
-		return -EINVAL;
+		return -ENOIOCTLCMD;
 
 	ucmd.ubuffer = (void __user *)arg;
 	err = get_user(ucmd.user_size, (u32 __user *)ucmd.ubuffer);
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 1ed914db513d..6ea2d3d36f70 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -414,7 +414,7 @@ static long luo_session_ioctl(struct file *filep, unsigned int cmd,
 
 	nr = _IOC_NR(cmd);
 	if ((nr - LIVEUPDATE_CMD_SESSION_BASE) >= ARRAY_SIZE(luo_session_ioctl_ops))
-		return -EINVAL;
+		return -ENOIOCTLCMD;
 
 	ucmd.ubuffer = (void __user *)arg;
 	ret = get_user(ucmd.user_size, (u32 __user *)ucmd.ubuffer);
-- 
2.56.1


