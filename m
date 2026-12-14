Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C58C606A329
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 09:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mkg7UnRH;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hB/G1UBE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TaTtph8uLHiTZBjGjh6sK95k/UB7GAC5nPlODsj7jIU=; b=mkg7UnRHPaoqfb
	/tZkUFbhr1xzn6evo8GF3h8559L3C1z5BzorMp585ekjzV8l8Z7dw3Z9vIsIDQLDWRhSTY6/F1BSK
	iALsYBVsjaIkVehQ95VYDyTssP4CbVWodQgKmbLTCGhCzH+j7n9o2+6nFEI33EqUxdL+doU3YjiNa
	ESCVNsyzqr3HL9N/47ErLc/81eLwAusvSkr90FRP2fX9inuVOt4nTsQ9SxJ3UF+/43v8KdgHOHWF6
	jk6FRbsz1vtTl6EUMwi3dh7rxjBGvg1VD27BDKAb5NZllV5gv3sVz0r3H1DIr0SnVBJw0L9yOS2yy
	SCIgupo9nE4iVzK75umw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1vj-00000006mxB-0Qh6;
	Mon, 14 Dec 2026 09:01:11 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1vf-00000006mw3-2qAg
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 09:01:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797238866;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TaTtph8uLHiTZBjGjh6sK95k/UB7GAC5nPlODsj7jIU=;
	b=hB/G1UBEDX6oTelNJybokeR0pF64XP0euTKaJcywkUjNx8EGmWnP/mkUhnbr2pTZ9bPijq
	qyJZE5P4vr+ZiUv4gR+Kc6SQgrM7cY991vMl2Sj6E2FhCZq+KhoOQeRjwCrdcX2/Fw2ndU
	xWe4i6cuYjQjzKGWvf6tXm9zDI9IlBg=
X-MC-Rep: binary re single
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-592-2WGMaUnZPWm-ronDYS00TA-1; Mon, 14 Dec 2026 09:01:04 +0000
X-MC-Unique: 2WGMaUnZPWm-ronDYS00TA-1
X-Mimecast-MFC-AGG-ID: 2WGMaUnZPWm-ronDYS00TA_1797238864
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so2192750b3a.1
        for <kexec@lists.infradead.org>; Mon, 14 Dec 2026 01:01:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238864; x=1797843664;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TaTtph8uLHiTZBjGjh6sK95k/UB7GAC5nPlODsj7jIU=;
        b=vjHGF7MDFO9rezKY8Jan2M2+L5DoWFdEMfmh1le+gyb9tKyzRq3SZeMBnPFlAtTAzM
         QiNbVR9IFPHanvO+R2LYAsXp9i3C67AWRp6RJWeaIiQGSuOgk8lb/WklE/we/zgyFXlS
         63EJAoyYRhZIZr7KeFzKvK02zAsM//XvP6aySMRQaqXrv54XiPswjesEyRwdMv86ka99
         s365/zkYjynzB7pELatZ2JmAEce8EK0e4VhzhZ2G5ZbO5vDUrYUlHCwNrTzjpkDhtlbk
         iFXmCLverWuHzbY0NT8Xudh8lqzkH/o0SiMY3+qMhr9AUOR8ZOgGHvYMhKJQPlvNFdRF
         RYfA==
X-Forwarded-Encrypted: i=1; AL+hErGs7nKSf+bDR9jfSL/3C1YCHjZe7+EoxG61UAmqJH6egaVYVHhLwc6ca5r4YaTfCwh2/hWeQA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEXyw54pMGDLEuVrza8RAOnm78Ejyg9T8YuiFnYXccBW9FlHGVY
	qUcCosutcufxzNlWvFI9W4WQsLp10gLCtQBoR9LfEw1ufxOlVcphsl3F2TGJviX3M2o6kuK9VAd
	SNGABnvWsL5S59ekmIQS9UMrBsfD1m33k5FZYnx3l/Yu8JReB+qMHzxrHUXIiaA==
X-Gm-Gg: AZFdTZe4VQFrZGfIzcIvMNeOEKor/6C6Szox1vq3VfI2yEVMTEALH6DIEJlCt0o9+Iq
	+PiF0p59e18InUiX7S17O2Uxx1aZMGLH3gan2SigJV7HzYZkn1CjKnMOHl1am44VNfqd5IXC/uK
	lup/Cq6sjulCCr59Rq+8FKzmRb0aRa3GW3WdJQ/fxdC0xzSKeUncyXWYlaWjpXi2kp9iTLx4HWD
	aW+4Kcfw98gq7IRp4drfgQw5nlEKaSdDDNbcHwsL8GkhnZ7bFJ6BkMjrC8JR4TqSL0EuhIxunr+
	WN3bKHZ7UpgcfqI3wUFTefuLH9AA+ER/S6Xa1inQIcxt4SPPIHalGbj78Wz09IUAfe70o3uXMvr
	mCCe5FSNwPb2dtANgkm1ucBb+xnHFxw0kfn1y4lpuaHFR0ChqP6ox1aVT8qH9dR7zBs38
X-Received: by 2002:a05:6a00:194b:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8e983e3919bmr4818376b3a.33.1797238863699;
        Mon, 14 Dec 2026 01:01:03 -0800 (PST)
X-Received: by 2002:a05:6a00:194b:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8e983e3919bmr4818343b3a.33.1797238863260;
        Mon, 14 Dec 2026 01:01:03 -0800 (PST)
Received: from [10.76.99.122] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44d937bbsm3090430b3a.30.2026.12.14.01.00.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:01:02 -0800 (PST)
Message-ID: <22329986-0c34-4a90-889b-850e5227fbc9@redhat.com>
Date: Mon, 14 Dec 2026 14:30:57 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] selftests/liveupdate: Test ENOTTY for foreign ioctls
 with a NULL argument
To: Chris Down <chris@chrisdown.name>, Mike Rapoport <rppt@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, pasha.tatashin@soleen.com
Cc: Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 Pasha Tatashin <tatashin@kernel.org>, linux-kselftest@vger.kernel.org,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-api@vger.kernel.org, kernel-team@meta.com
References: <cover.1796710977.git.chris@chrisdown.name>
 <0067006dae21492b44e9862a1a4430e933bbcbb4.1796710977.git.chris@chrisdown.name>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <0067006dae21492b44e9862a1a4430e933bbcbb4.1796710977.git.chris@chrisdown.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 6cRDoxwhxZr1kQvCxxyz8mJrAHxLgRlBsolf0q5UO6M_1797238864
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_010108_234133_6F327FC6 
X-CRM114-Status: GOOD (  17.95  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/26 11:53 am, Chris Down wrote:
> Check that another driver's command whose number falls inside the ioctl
> table of /dev/liveupdate or of a session fd fails with ENOTTY when its
> argument is NULL, and that a known command with a NULL argument still
> fails with EFAULT.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  tools/testing/selftests/liveupdate/liveupdate.c | 17 ++++++++++++++++-
>  1 file changed, 16 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
> index 3e5a29b070f5..f3d4589d3915 100644
> --- a/tools/testing/selftests/liveupdate/liveupdate.c
> +++ b/tools/testing/selftests/liveupdate/liveupdate.c
> @@ -534,12 +534,18 @@ TEST_F(liveupdate_device, preserve_many_files)
>  #define LUO_NR_BELOW_SESSION_BASE	(LIVEUPDATE_CMD_SESSION_BASE - 1)
>  #define LUO_NR_MAX			_IOC_NRMASK
>  
> +/* Hmm, it's another driver's command, but with a familiar number! */
> +#define LUO_FOREIGN_CMD(nr)		_IO('T', (nr))
> +
>  /*
>   * Test Case: Unknown IOCTL Numbers
>   *
>   * Verifies that command numbers outside the ioctl tables of /dev/liveupdate
>   * and of a session fd fail with ENOTTY, not EINVAL, which is reserved for a
> - * known command with a bad argument.
> + * known command with a bad argument. Also verifies that a command whose
> + * number is in the table, but whose type is not LUO's, fails with ENOTTY
> + * even when its argument cannot be read, while a known command with the
> + * same argument still fails with EFAULT.
>   */
>  TEST_F(liveupdate_device, unknown_ioctl_number)
>  {
> @@ -567,6 +573,15 @@ TEST_F(liveupdate_device, unknown_ioctl_number)
>  			buf), 0);
>  	EXPECT_EQ(errno, ENOTTY);
>  
> +	EXPECT_LT(ioctl(self->fd1,
> +			LUO_FOREIGN_CMD(LIVEUPDATE_CMD_CREATE_SESSION), NULL), 0);
> +	EXPECT_EQ(errno, ENOTTY);
> +	EXPECT_LT(ioctl(session_fd,
> +			LUO_FOREIGN_CMD(LIVEUPDATE_CMD_SESSION_PRESERVE_FD), NULL), 0);
> +	EXPECT_EQ(errno, ENOTTY);
> +	EXPECT_LT(ioctl(session_fd, LIVEUPDATE_SESSION_GET_NAME, NULL), 0);
> +	EXPECT_EQ(errno, EFAULT);
> +
>  	ASSERT_EQ(close(session_fd), 0);
>  }
>  

-- 
Regards,
Mukesh Pilaniya


