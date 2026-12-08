Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB17606A31D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 06:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K0zJTPP9;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bQIolEbQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tPQHZ0hZJz2cpaetitYyEteltecVC53aTEpxDcr0UkI=; b=K0zJTPP9JxTXalRKhwv+BWO0ZI
	8kikVircwHNpyko48AYJ53Ntrp1RpPs5EZNmc5rqTQg4LbUtj6ssw3h7DHUyApAUMoaiwOYwQle9j
	81Jo0fhX0umm3EFJkV5cegqudtMmgQ/BHjgMkKxRxUtUmTxj4rcwMmZt6r50hC840DvXyJQ1slEdR
	8KG3PYy8D2ktarYGI2qveSdCMdYCj+mxTRgb8koayidJXd9Zm7GV2lTSFJrDeypUW79PImxzjFUL3
	i44rq2NrRECREZFrBh+xvBBKSpyYlOjh8+vWkLrjuCk08oaZ59jwkI/lV+yinjNIbHclPMKs+TDkh
	9xnPUEjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaoc0-00000008H2M-1DsF;
	Tue, 08 Dec 2026 06:23:40 +0000
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaobv-00000008H00-4C3a
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 06:23:37 +0000
Received: by mail-yx1-xb136.google.com with SMTP id 956f58d0204a3-675617e81f9so3637870d50.3
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 22:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796711015; x=1797315815; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tPQHZ0hZJz2cpaetitYyEteltecVC53aTEpxDcr0UkI=;
        b=bQIolEbQyFDgh6zS/eZ6We+EPzqVzaZBE3l2l9mr2mJ9ImQdKosL8h14lie/YmTGKf
         cIcDlQf6BWZ5pozo6nFOh3EfV79Qd4EUtYyUHPRsT+yDXQUHn6WRt4l9l9BozvIxoWhS
         HCp6FllS9nhNXiRMAVeGZwqGSrar+ZR4osBLk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711015; x=1797315815;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tPQHZ0hZJz2cpaetitYyEteltecVC53aTEpxDcr0UkI=;
        b=z6J3OdQyiNjYWrG9sMM8h8YjOqu5PNGSkmibXGHs36JBSarJd+/gypthAaPVgd79ab
         9jBoun+PNykMQpCHIyi9y2SIPXBn+6ZMzAso5TE2gAVBR80meHpHMj+Wx/Bgfe8p9rjQ
         UTij3UnzqdftTqoBsTgREzt8xVaVu4SW/b3D0zNiGgQK/DuYixUobS0fWJsvZOIPl5PT
         vvU6XS5VgI5b4WecSg+z89EYI8AQ3gzDVgVkg68J5gjLgM1sXB9At5ndE5hxxy98DTd3
         YBu/7zkPOfVXSPsmO3nxtSRRSyAEU3dmiSDJ2C6TEq7+luEkNS8/z5FmnHs6QM+kaq0g
         Z03A==
X-Forwarded-Encrypted: i=1; AL+hErFEJySLt1CjlzsljHhet4kSRlKLe3hU2tvTM7cQLKTTSCbsZ3pAkZCABsRqlKD+MgAiHBaOgQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uF5HVttE2EDeZBlltPzkEIG2PmBlDfBoUoBbidkZzhlGo1RhL+t
	rNNkvnprdm+8NqDmlO/gV3hWrDXmwr1hi12BINhwSlfrLID7hwEgcN7jMSTwkJDU2DA=
X-Gm-Gg: AZFdTZemkTtVnWbrJR/gq2RjqO1Zk+iKE/l1OaPjlBFjFRHGTlHatZYQM3P1EX4YJgK
	a9yPZc+n7kEtzavxuwSWlN6aYn9DpUOUsWASTr/BSO1DHUcVoZ2DqlvleNFi0HcFwuFbfM0buw9
	fyOVLdQLGxAW/LP2P6nhmwyGMEOPeCl/neQ8b8IfHz+PZo+zT3I4S07ONapw0WIwPJyO8bbEjDw
	85h89MUtwe8jAKzLn5DS5TdRFiXIMLb7DyYQsxYKz+x893ugmQb/8/ZCEXkcfJOrY0MXmGpfR3n
	uQkTarcO6hdyod5w4OuQdoJwmm+iK3PeQf4BPsrxc/ZIKvJtl/pfh3gvbLRp2eG0SOyT1eJPxaE
	lNtLThdv4c6l4zsd+SDUQfvjbgqDC42c1E4HQLJiactLtxN/6DKQ32EA26+8+6PmdUFnHexuaok
	wF8NjoOUPS2MEeQ7vwWzTDlG4Uoeb4mHWaVO/fs767TFUaoDV9GVLROz0vruttV7XWr/NSAcTHl
	isvEGp4ML/EZ4vYzg1gFpO9Ilp7xjd0dZ4vJBnFldQTutezs+W5jqOpyRDeu47U06ea2e8gCosN
	ruCdm6XT+D2hHZjIUmEjUhmEA8n9ASwo+tJXvN2AAFMNWr6ghKs9BRm0zcg2WR/G0A2UKlVX0XQ
	1m0EqTp/5tcUqeWdExgs//6lixBfLOkn86aF1g7FI1ASR3fh0I1e3dd7jMcShJpo6abjVoYO5Tt
	SIU4CmkwmBR7NAN5sat+vlKR7pyb4qL6kerlkR6VlXOGOtx+gRGCxVj777DtleVzNNYQx2qs3Ti
	4IaTdg8+RUvHQH9KTNj8/XgVShcGeKXbYldjXujf6z1
X-Received: by 2002:a05:690e:4882:10b0:67b:fe86:5d5e with SMTP id 956f58d0204a3-67f72441eb1mr3917000d50.89.1796711014509;
        Mon, 07 Dec 2026 22:23:34 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1b54fsm5835604d50.15.2026.12.07.22.23.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:23:33 -0800 (PST)
Date: Mon, 07 Dec 2026 22:23:29 -0800
Message-ID: <0067006dae21492b44e9862a1a4430e933bbcbb4.1796710977.git.chris@chrisdown.name>
In-Reply-To: <cover.1796710977.git.chris@chrisdown.name>
References: <cover.1796710977.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] selftests/liveupdate: Test ENOTTY for foreign ioctls with
 a NULL argument
To: Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>,
    pasha.tatashin@soleen.com
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Pasha Tatashin <tatashin@kernel.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_222336_064071_D8DB9E4A 
X-CRM114-Status: GOOD (  12.81  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check that another driver's command whose number falls inside the ioctl
table of /dev/liveupdate or of a session fd fails with ENOTTY when its
argument is NULL, and that a known command with a NULL argument still
fails with EFAULT.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 tools/testing/selftests/liveupdate/liveupdate.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
index 3e5a29b070f5..f3d4589d3915 100644
--- a/tools/testing/selftests/liveupdate/liveupdate.c
+++ b/tools/testing/selftests/liveupdate/liveupdate.c
@@ -534,12 +534,18 @@ TEST_F(liveupdate_device, preserve_many_files)
 #define LUO_NR_BELOW_SESSION_BASE	(LIVEUPDATE_CMD_SESSION_BASE - 1)
 #define LUO_NR_MAX			_IOC_NRMASK
 
+/* Hmm, it's another driver's command, but with a familiar number! */
+#define LUO_FOREIGN_CMD(nr)		_IO('T', (nr))
+
 /*
  * Test Case: Unknown IOCTL Numbers
  *
  * Verifies that command numbers outside the ioctl tables of /dev/liveupdate
  * and of a session fd fail with ENOTTY, not EINVAL, which is reserved for a
- * known command with a bad argument.
+ * known command with a bad argument. Also verifies that a command whose
+ * number is in the table, but whose type is not LUO's, fails with ENOTTY
+ * even when its argument cannot be read, while a known command with the
+ * same argument still fails with EFAULT.
  */
 TEST_F(liveupdate_device, unknown_ioctl_number)
 {
@@ -567,6 +573,15 @@ TEST_F(liveupdate_device, unknown_ioctl_number)
 			buf), 0);
 	EXPECT_EQ(errno, ENOTTY);
 
+	EXPECT_LT(ioctl(self->fd1,
+			LUO_FOREIGN_CMD(LIVEUPDATE_CMD_CREATE_SESSION), NULL), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd,
+			LUO_FOREIGN_CMD(LIVEUPDATE_CMD_SESSION_PRESERVE_FD), NULL), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd, LIVEUPDATE_SESSION_GET_NAME, NULL), 0);
+	EXPECT_EQ(errno, EFAULT);
+
 	ASSERT_EQ(close(session_fd), 0);
 }
 
-- 
2.56.1


