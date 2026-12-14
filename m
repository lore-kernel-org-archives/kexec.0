Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D9A606A331
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 09:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ypktbilU;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EbTGcN1S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fa0kqZ+2O3BN0koVC7P+U6WEUA21Bvh+ete5sSnQWNw=; b=ypktbilUcvU30S
	+eoWul8xyDrULZLNLc43F4MjwTJ8OUhaCAbD44e0ZAzSgxzIBlBpyxhkTQeybgklDKdgXpSPXUL5i
	mi1k1t5EJBQilS3MYeSZ5Ct2CVR0F/EdqZU29+/6NZCZHRIaGP3b6z2lOz/LffSagBJr6mEHIySaM
	6mfvXWPH4poAVImEPa1aenPfb/Jpf4G2pSosvvMx/p1hQ02sxFJk8N8N6aImobmSeMsWm+31/9zSx
	6fruO9swnA4jkhzs1/6lYHTaRZM08ZFlUqoGZZQSlrb069aor+AjSoMFKFtSj/1eixDkEBzJrF0hM
	KuQ0bRyWsaaHjd0TWG8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1vE-00000006mnS-4Bgo;
	Mon, 14 Dec 2026 09:00:41 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1vC-00000006mlc-1r8U
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 09:00:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797238837;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fa0kqZ+2O3BN0koVC7P+U6WEUA21Bvh+ete5sSnQWNw=;
	b=EbTGcN1S+oWyNWJXL1nXwa5ezBhiO49vfvfBs6HHgQtRGk/N0iYub8dT6c+jn4ZHAdnBLD
	o+ndsIEL3hQtwvfURL19b3mOHQhPuNFkEW1A7F0sgjGIueYn9YTsH4FwfMulwW+JtD7lCx
	SWrsDIWzZ0/gna3KI6J2TEZ793wp8zo=
X-MC-Rep: binary re single
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-677-X-gwYgNWN-adStCdt-MtvQ-1; Mon, 14 Dec 2026 09:00:35 +0000
X-MC-Unique: X-gwYgNWN-adStCdt-MtvQ-1
X-Mimecast-MFC-AGG-ID: X-gwYgNWN-adStCdt-MtvQ_1797238834
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f045e399acso12649075ad.2
        for <kexec@lists.infradead.org>; Mon, 14 Dec 2026 01:00:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238834; x=1797843634;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fa0kqZ+2O3BN0koVC7P+U6WEUA21Bvh+ete5sSnQWNw=;
        b=dzGH07RBBvtrDnuVZ8nEMvY+QWVS69lTWf/atxE9/aZLtN0kP/XZ0Y6Sr8NVlm6zm8
         Xy1AEQ0zZx6qdtBIEAwipvihzoxyu9mVTVu7WRz3gBPvlexvZSpFwRAKEC21JJ8lSFWm
         o+w5PakazY7HO/KGhUe783YFd3K1SXSwjERQOPUSnML7Z7hKJUsjHbOWIPAYTbcuWoDz
         CV2424jifho0upzl3PUZMibEGoYXZ1BZLePDHGxQUhtnzRCKnjQ5w9Lwtsgdco6w8R35
         UdTh+ZDurMGbbcnHYNaYRBPjD9H0iPMxTBof+k+ooIUCxUG50GgMolFj1k+PTG6Eysci
         BaUA==
X-Forwarded-Encrypted: i=1; AL+hErGgAT2A7Yppx7/ol3/eTEog6ZAEtndWPD5rSywg4cfSeY/8k5X6mhgWn2VVJWICyz8aSOOgdw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFyaWX+OhCBnP6XPC5TrFOxlC+N+fi3YxhNHpVHgklJBsMICI99
	1u25VzxGSd5bjk1jQJGARSH9KoGF5OhGXCPKat1U1IcXdukUb8Y3wxhWlJqlhpKVo1qSo0d4LP3
	dRC2XXWgH55fXUVzqvCOEC5UuRQR+wPAcqwvr5R9Wr3tBQw/ylN0gKR42coT2mg==
X-Gm-Gg: AZFdTZfYmuH+Ckri4fPft65vyi0kHrXzEd737g+k1qZbVa6RHHWNdrzwI5gBEcBZz2W
	pvBSe+N5Uc5WQkpSJyhqWMgg1NgMvNoxgoWcLbSmo5vL80K3ycJnRL1fIqmg4ACnre2NhFCBHzv
	CWhwdlMy1YUdmB4Yx+coiO1Km+CYuEAjbfaxpT9fdatg9SXF1tKaJHQegVaygLPzAC+La2BeMRW
	/M6Bc0id4E+SJLpk8lW5Nj5a1uPRJ2LXenMzRgFYwUScW0WIHeqnKaj2DC3wVN6IFVz82jkH1nz
	xx2XaBBGqEtVA8sMBbqCKXsXjuCWm7Kzo4FBq5XeKnjaSa53ej7MxgYR3yllNaQbKdoKbycVVIf
	mojTDZIHzInC1pkHFv6Eb+LuoA8XxNleSMbKoc2CRYymLJLc2K4dyaROWEtRPLte76Vk/
X-Received: by 2002:a17:90b:3f0e:b0:3b5:b5f3:5300 with SMTP id 98e67ed59e1d1-3b8e05c038emr4948323a91.17.1797238834300;
        Mon, 14 Dec 2026 01:00:34 -0800 (PST)
X-Received: by 2002:a17:90b:3f0e:b0:3b5:b5f3:5300 with SMTP id 98e67ed59e1d1-3b8e05c038emr4948260a91.17.1797238832545;
        Mon, 14 Dec 2026 01:00:32 -0800 (PST)
Received: from [10.76.99.122] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d7b7dsm17128317a91.11.2026.12.14.01.00.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:00:31 -0800 (PST)
Message-ID: <bae7b87d-5fde-41a6-9958-da166f6110e5@redhat.com>
Date: Mon, 14 Dec 2026 14:30:26 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] liveupdate: Check the ioctl number before reading the
 user size
To: Chris Down <chris@chrisdown.name>, Mike Rapoport <rppt@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, pasha.tatashin@soleen.com
Cc: Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 Pasha Tatashin <tatashin@kernel.org>, linux-kselftest@vger.kernel.org,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-api@vger.kernel.org, kernel-team@meta.com
References: <cover.1796710977.git.chris@chrisdown.name>
 <ed2f5a38d7a7fb4adb21d1f74bf389ada90572e3.1796710977.git.chris@chrisdown.name>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <ed2f5a38d7a7fb4adb21d1f74bf389ada90572e3.1796710977.git.chris@chrisdown.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: BlPvQvsT30AZ4tBusNYrzipKGLhxoifE93g7N-KazNE_1797238834
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_010038_558992_8D3D78E9 
X-CRM114-Status: GOOD (  19.85  )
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
> luo_ioctl() and luo_session_ioctl() read the size from the first u32 of
> the argument before they check that the command matches the op in its
> table slot. So a command from another driver whose _IOC_NR() happens to
> fall inside the table gets EFAULT when its argument is NULL or otherwise
> unreadable, but according to liveupdate.h, this should be ENOTTY. For
> example, with a NULL argument, TCGETS on /dev/liveupdate and _IO('T',
> 0x40) on a session fd both fail with EFAULT.
> 
> To fix this, let's look up the op and compare its ioctl_num before
> calling get_user(), as fwctl_fops_ioctl() already does.
> 
> Fixes: 81cd25d263a1 ("liveupdate: luo_core: add user interface")
> Fixes: 16cec0d26521 ("liveupdate: luo_session: add ioctls for file preservation")
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  kernel/liveupdate/luo_core.c    | 7 ++++---
>  kernel/liveupdate/luo_session.c | 7 ++++---
>  2 files changed, 8 insertions(+), 6 deletions(-)
> 
> diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
> index 34422b81beaf..0dc6c1c81c10 100644
> --- a/kernel/liveupdate/luo_core.c
> +++ b/kernel/liveupdate/luo_core.c
> @@ -396,14 +396,15 @@ static long luo_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
>  	if (nr - LIVEUPDATE_CMD_BASE >= ARRAY_SIZE(luo_ioctl_ops))
>  		return -ENOIOCTLCMD;
>  
> +	op = &luo_ioctl_ops[nr - LIVEUPDATE_CMD_BASE];
> +	if (op->ioctl_num != cmd)
> +		return -ENOIOCTLCMD;
> +
>  	ucmd.ubuffer = (void __user *)arg;
>  	err = get_user(ucmd.user_size, (u32 __user *)ucmd.ubuffer);
>  	if (err)
>  		return err;
>  
> -	op = &luo_ioctl_ops[nr - LIVEUPDATE_CMD_BASE];
> -	if (op->ioctl_num != cmd)
> -		return -ENOIOCTLCMD;
>  	if (ucmd.user_size < op->min_size)
>  		return -EINVAL;
>  
> diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
> index 6ea2d3d36f70..42b70953ff92 100644
> --- a/kernel/liveupdate/luo_session.c
> +++ b/kernel/liveupdate/luo_session.c
> @@ -416,14 +416,15 @@ static long luo_session_ioctl(struct file *filep, unsigned int cmd,
>  	if ((nr - LIVEUPDATE_CMD_SESSION_BASE) >= ARRAY_SIZE(luo_session_ioctl_ops))
>  		return -ENOIOCTLCMD;
>  
> +	op = &luo_session_ioctl_ops[nr - LIVEUPDATE_CMD_SESSION_BASE];
> +	if (op->ioctl_num != cmd)
> +		return -ENOIOCTLCMD;
> +
>  	ucmd.ubuffer = (void __user *)arg;
>  	ret = get_user(ucmd.user_size, (u32 __user *)ucmd.ubuffer);
>  	if (ret)
>  		return ret;
>  
> -	op = &luo_session_ioctl_ops[nr - LIVEUPDATE_CMD_SESSION_BASE];
> -	if (op->ioctl_num != cmd)
> -		return -ENOIOCTLCMD;
>  	if (!luo_ioctl_type_valid(session, op))
>  		return -EINVAL;
>  	if (ucmd.user_size < op->min_size)

-- 
Regards,
Mukesh Pilaniya


