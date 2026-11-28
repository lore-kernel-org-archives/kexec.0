Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0CF606A321
	for <kexec@archiver.kernel.org>; Sat, 28 Nov 2026 18:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X5r0FmdK;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gNW763jC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PW6VqNGtt0Xn7Z9rDv8x1cEDI/qhpG4GN81tYMe/l/E=; b=X5r0FmdKWclpkei0kKXCTncbTU
	Iawg58AshGcXEgjyna+/hPnsL7HUpH37fHIyyiC7jjEHrF67DZvixl+svLbp30UDWsbC4pSKsKyiC
	Zwm26w5QLIjV+PjbFFvf08T+X4RTcc27H7AOddhYbxwzLBPEOd8VgpHD3Kj6m4PzFjw7ay30BOtU1
	q5IhQ3ukh3tpplXWlssgp+oabZDpyhG0UHqUelJP1GAtH7NjeQx+Q5SXZSyf4cXn3xrlS63TOGbGL
	XgFaKW/ZEA2VMlKd18JENYhfBDUzGq02uyfh5iBwvTh4EUVuMwOIZsF91E9cSFqboWRudcpmQ05nu
	jaJpfZ7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXN9T-000000016F1-3Ida;
	Sat, 28 Nov 2026 18:27:59 +0000
Received: from mail-yw1-x1129.google.com ([2607:f8b0:4864:20::1129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXN9O-0000000168r-2iVr
	for kexec@lists.infradead.org;
	Sat, 28 Nov 2026 18:27:56 +0000
Received: by mail-yw1-x1129.google.com with SMTP id 00721157ae682-8b4c2da74c0so59466477b3.1
        for <kexec@lists.infradead.org>; Sat, 28 Nov 2026 10:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890473; x=1796495273; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PW6VqNGtt0Xn7Z9rDv8x1cEDI/qhpG4GN81tYMe/l/E=;
        b=gNW763jCPnpoOgeK92fL78MCU2WlWpr2sFF3+yaqTuLLMNnut+8Jr2jXYtNT/iS7An
         K+/AvzlUSaXBGOMB7XrV5DdUPJqIQ+FfKUUi0cYKHHc2QK8IrSxHGjOVK3+63MROIYap
         rGlhPwSyM79CdJeBXkjevWBNcVywy7g5MMcBY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890473; x=1796495273;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PW6VqNGtt0Xn7Z9rDv8x1cEDI/qhpG4GN81tYMe/l/E=;
        b=VfE52QkZnQ/KL5FmkYT/n4Cal3rKN8PLqSn9QpCJ0OwRCNQyZscyNjlwfsopXws+JF
         CH4Ri1dNVQNmYIz61GBRsG6X63U9pVWojkKJ/C98WW3onpzcinh47a8YwRPinliaxlXt
         BSUq2Ta0I0mqd9ewH8V5ToseK22+Xs0+gkpqQE4WJoSwkdibhjNqekKRt0IMUwMLu6Uy
         U0oBVkYx5GY6fJUEZIBsqUWtSFpD6hfzgp4T0ITpDPGmPaeBkLojWEfIIlaTdAqX9FTZ
         GSVFL7SDraE4ZnAAaCdfjG2RKKHHYk/fZ7IpmhTIwS/MFj4dz8uT4N2NNLgAL3paH02g
         q0Vg==
X-Forwarded-Encrypted: i=1; AL+hErExw3nKCkIuXqiP3KKpcaRCQtMiGlEYhDGS2X3FIgLLeRBru6ntebq91ttxUpaRTY9LGha9Lw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+ee684Tm6YPOH7CRvC05Fh4jcYnPSYN6wdu7URJLvzv45wk+kS
	ox+2aW1qfdQDbyI82dFINKPfjM0l8lyV0DkZ8rbymjLEyGFrJ5K8ksoap99dPRy6rKQ=
X-Gm-Gg: AZFdTZemA7qNteHYiOTYdY8EAwQMliw8xkPwaHXDp/Cqmsh0mCBj4m4oNFG2skMjPXA
	MP8vHJQrNw40Fyp65G/0C51zEdbFArJ8q+UzhCUogXxZD2kRofax7lnKcIhE8ixOkTvEmPmWo2h
	NMNJnTeVsm2p6934j2XoiPMEsodvB1m0whuBDarcriDkzt/h253vJyErHNZbklGT0AJ9WK6pkbo
	ApBtUeGiz0YWdxslbxxqRzJTWTHm5rcSb6T640Ew3hI9kvnUb6xb8MfdyzTMVzNtANBOndViexw
	a6i32eHoXwm669aejD+evGxTO4BX/XEDFefsFlAD1jrg2FiOMmy3GswQNI44FiPWZ64E4maW2Fh
	6t+Mia16yVZB0hV2YJB+GfA+AOOM3jcqcjWJLInKxyYGsDUIwPgHdissX3XypW5YGXZ6qq71/ck
	N5waYZXuIvwIGcpKxY2UZdeZFW3tzb67sTS0f16EOyycYZM01HOxp0XWk1DhdoOUnLRcO5bAPl9
	PygUKDL11oF9124GnfSQKYvhK8CtScIEfY9LXjzr2ubeOKBvke184STJxTC967+QsqASdspgSAf
	2YXKPtaHNIkEZ04rrDwFtafy+7Zn9K5GJBsrgj/mvR77IQUaLs1OkPrJkiHvzmv02y5ZEvaWXzP
	elkM9geD8zyIMnBqIdMbcGAq0H2dsgRKD1WYn4tvylWW7/HUdiMpS7Y/XRIywLP2o1bR78vAPZz
	HGm9jbdKOe5TY7X5hrzWTrAx9c+10pI+QDYdvCCCAU5gAfiG2RN+w03jtZXjnhgQ2JmAsZ5k54i
	0b8UKUH07vS9Dnyer6QisY=
X-Received: by 2002:a05:690c:6213:b0:8b4:dd2b:10dd with SMTP id 00721157ae682-8b52050f0demr78249287b3.64.1795890473377;
        Sat, 28 Nov 2026 10:27:53 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202f90casm107671227b3.28.2026.11.28.10.27.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:52 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:51 -0800
From: Chris Down <chris@chrisdown.name>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>, Alexander Graf <graf@amazon.com>,
	Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 2/9] kho: Make bootmem reservations visible to fleet
	monitoring
In-Reply-To: <2vxz4id3wgu7.fsf@kernel.org>
References: <cover.1794383544.git.chris@chrisdown.name>
	<c41c639fc5f453d60a265ba42a233f2ea5b48319.1794383544.git.chris@chrisdown.name>
	<179443886218.2329176.10742245280418377061.b4-review@b4>
	<20261113003059.056dd036a6546756@chrisdown.name>
	<2vxz4id3wgu7.fsf@kernel.org>
Message-ID: <awsdJ3sKM6Kq28Yi@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_102754_716952_4E7DABA8 
X-CRM114-Status: UNSURE (   9.73  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pratyush,

Pratyush Yadav writes:
>I have a internal bug assigned to me to fix this. It would be great if
>you could fix it for me. I'd owe you a beer ;-)

Deal :-) I'll send it separately from this series.

>Is it really that hard for your collector to sum up the areas. I don't
>mind this change since it is in debugfs and very simple, but I'm curious
>if you really need it.

No, summing them is easy. The point in v1 was that the collector wouldn't
need debugfs at all, and once the total is in debugfs next to bootmem_len,
all it saves is a loop. I'll drop this patch and its selftest from v2, and
we can come back to it once bootmem has settled down enough for sysfs.

Thanks!

Chris

