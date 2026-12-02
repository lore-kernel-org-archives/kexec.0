Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643C6606A697
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 22:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BxQKZ4VF;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=DGGfbnlG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YyGJAbbLwIUDMcOfQaYYexeIbB0UeTeit4/TG86RwKk=; b=BxQKZ4VFOhdJOE4JH++nrA4LsX
	hqNTls5gAZzJiAwL72HHhW0q+yZjeEuxA5kpcLtPSEDJMo0JompLpCVzwIBRaVWqsTztJk2nlORgo
	V/gfmJJmwQEJTOExe772k3Dj9hkvng8E41Rg7vbWi35vPdxkw8OtHeI4yNqE9C3d3A0TFL99/U50k
	LIQojHD8sjBBlI9/tSNYNe5KXpWp2GYnM/E01/ZTNlD97pHFROERWws2BjI4skDfUWVwI2tWlWWba
	ApmagJ2ztV9ZQHvQQSe3aumgPkDjwZiRYY3kJ5uBj58HSqzFCcuFdVErWhVNgEdDwjJ+VZmWx4mK9
	sn9sdZYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYt4D-0000000CweG-01OP;
	Wed, 02 Dec 2026 22:44:49 +0000
Received: from mail-yx1-xb12a.google.com ([2607:f8b0:4864:20::b12a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYt4A-0000000CwcP-2Ypm
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 22:44:48 +0000
Received: by mail-yx1-xb12a.google.com with SMTP id 956f58d0204a3-67da62357acso4358319d50.0
        for <kexec@lists.infradead.org>; Wed, 02 Dec 2026 14:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796251485; x=1796856285; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YyGJAbbLwIUDMcOfQaYYexeIbB0UeTeit4/TG86RwKk=;
        b=DGGfbnlGh3j40kvtc72xN3xQwrsHX77dAY45myndqm1r+A6mAtmnqbN05VhOTPb5fV
         KNQeUZBtGPUyNhPBOp/YS/b1fLn4VOuNQmpO/+FnQZ6PewtkzmB/9A75KqoEFG1R59jI
         1SziJlVVShkQgD7OrypQAAkO1hRX+wQWnSknI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251485; x=1796856285;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YyGJAbbLwIUDMcOfQaYYexeIbB0UeTeit4/TG86RwKk=;
        b=naN0Ob/by6BTycuSb3tUaeExkj+mtiIj2zykk22FOAdGmlNpqdvSCybIbV2rYc9OI0
         bIu7tkZqWhDtr21HVpTGe6WxGe610EOrwgdMTYpQuLDi3rK1s4mKBJGp6AgRL7x8lzf1
         /kan7ip/dFrdnHui++ddk4hZ6Iyg3LajQQFWkG1iL3cVQyhGeL0SHMq70nyscbhtX38U
         w0w998PN/QJi3hZ7eK7QrSwJhn5bIANd2x4JEntYgaETQT+AHErTom8ydRexXb3TnC88
         ocYZo7s7/A0JAi80N/FqLC0KhIfNNyOqk8fxDlwcD+yegT3zJo9ivVo9NZAMsOACUtoa
         nVzg==
X-Forwarded-Encrypted: i=1; AL+hErHFMBGIu9rXKQopBKjFDBQBxZP0ceyZJ3sPfsLvOBTVUpLce3d0s3F+myJhFE+43UJWq2hPXw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/2Tn/05iWrQxF9EQ8DmlkD0Mo5m1OpKo1x6YyLIY0zVyKwidsw
	JQ2dMQEBcmcuxy5Jpeg4nHrdcALJ/bwbZwJxaLK53i+tHdxjPsBbQL8GvXPTOGdj/LA=
X-Gm-Gg: AZFdTZcWgBABywp0Jhpg/Ey8K4RSicbWhNaVgovYxn64GKWdX3gtyIfWzkWz6ohgkIv
	f64d4lNbB/GuXZwQ9v23x17JBxrQI67t/TAeQ5iLKQS2AfwPw1+ZFuEU1HVSMRNskDtmWJzndTf
	nQ4S6mEVhjlUQLT8P7n6+BxoOM6MXeYVIe4AOY70uURWW/5fti2dG66aqyUjwEYlBYqRofryqXL
	UoBbLxfmGuOHYFItTDLs4v7N1MSxWq4pP5zEvCz4YBOxLLVc8IWZ21BnYk501hOUj9kaoI9g05H
	WrfTKFAAkkchZBiytC+Q8A0ecl3IlM3cJH6pvoc/ndIi7ymNC9NzJlcppl/xJl6/FGJwxOzRyuZ
	EaL15S5LN0AHasWzoUAaGKBgC3jMSvCUNbWhACyWDA4PHSBD/F0STj8Bvh9a69srxWYu2cT41Kj
	3WBu0uAVt23Bvk9r0X9irAs2Tj6joC7rm8pyWDTQTEKxq8cBXRh7rzSj7o+EP4dctb2SylweSKW
	Si7HhjRgNc94YIUYAEtH74roIMfcDz2Oq/9CwYWECVp3DskGdRcVvYBAO4X+Gx2+SFllNLHJ/DL
	Bs4sQmU8fzXzPN4j9+jV5X5eNNJDEPou30zMzwlHunVt0M9kI6jT3hHzc90VH1EJqaU5sLmroZ4
	ggdJ36jN7GvBNPl+1N7W7/sEKxUJ4vbYpnMvGY51s+X/3JfLpw3JNbANVn4gW0tkX0x2NSE55Js
	70MQ1FGF+V556bvqf8M06GuTyEd5oujZ9l2LBg5BS/Bs9XhKEDwOZz3NZW27mbvjENgLYOGv3+H
	9j54KwgrgXP2E1pEjBkK5vHz9NCnUROJ7BEOoHjrOwd
X-Received: by 2002:a05:690e:4881:20b0:67d:c1e5:90a0 with SMTP id 956f58d0204a3-67df42c30cdmr13540399d50.11.1796251485458;
        Wed, 02 Dec 2026 14:44:45 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df330d552sm18678643d50.5.2026.12.02.14.44.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:44:44 -0800 (PST)
Date: Wed, 02 Dec 2026 14:44:42 -0800
Message-ID: <af0418a555337f9f016f8bf5d4853ad2e132396e.1796251200.git.chris@chrisdown.name>
In-Reply-To: <cover.1796251200.git.chris@chrisdown.name>
References: <cover.1796251200.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/2] selftests/liveupdate: Test ENOTTY for unknown ioctl
 numbers
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org,
    sashiko-bot@kernel.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_144446_715506_F7C22318 
X-CRM114-Status: GOOD (  10.60  )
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

Check that command numbers outside the ioctl tables of /dev/liveupdate
and of a session fd fail with ENOTTY, not EINVAL.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../testing/selftests/liveupdate/liveupdate.c | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
index 2dedd5fc2534..e6ed7a4142ff 100644
--- a/tools/testing/selftests/liveupdate/liveupdate.c
+++ b/tools/testing/selftests/liveupdate/liveupdate.c
@@ -530,4 +530,43 @@ TEST_F(liveupdate_device, preserve_many_files)
 	ASSERT_EQ(close(session_fd), 0);
 }
 
+#define LUO_NR_BELOW_SESSION_BASE	(LIVEUPDATE_CMD_SESSION_BASE - 1)
+#define LUO_NR_MAX			_IOC_NRMASK
+
+/*
+ * Test Case: Unknown IOCTL Numbers
+ *
+ * Verifies that command numbers outside the ioctl tables of /dev/liveupdate
+ * and of a session fd fail with ENOTTY, not EINVAL, which is reserved for a
+ * known command with a bad argument.
+ */
+TEST_F(liveupdate_device, unknown_ioctl_number)
+{
+	char buf[64] = {};
+	int session_fd;
+
+	self->fd1 = open(LIVEUPDATE_DEV, O_RDWR);
+	if (self->fd1 < 0 && errno == ENOENT)
+		SKIP(return, "%s does not exist", LIVEUPDATE_DEV);
+	ASSERT_GE(self->fd1, 0);
+
+	session_fd = luo_create_session(self->fd1, "unknown-ioctl-test");
+	ASSERT_GE(session_fd, 0);
+
+	EXPECT_LT(ioctl(self->fd1, _IO(LIVEUPDATE_IOCTL_TYPE, LUO_NR_MAX),
+			buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+
+	EXPECT_LT(ioctl(session_fd, TCGETS, buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd, _IO(LIVEUPDATE_IOCTL_TYPE,
+					LUO_NR_BELOW_SESSION_BASE), buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd, _IO(LIVEUPDATE_IOCTL_TYPE, LUO_NR_MAX),
+			buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+
+	ASSERT_EQ(close(session_fd), 0);
+}
+
 TEST_HARNESS_MAIN
-- 
2.56.1


